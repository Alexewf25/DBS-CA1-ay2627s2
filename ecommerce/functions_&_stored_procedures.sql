CREATE OR REPLACE FUNCTION public.create_review(
    p_member_id integer,
    p_product_id integer,
    p_rating integer,
    p_review_text text
)
RETURNS integer
LANGUAGE plpgsql
AS $$
DECLARE
    new_review_id integer;
BEGIN
    IF p_rating IS NULL OR p_rating NOT BETWEEN 1 AND 5 THEN
        RAISE EXCEPTION 'Rating must be between 1 and 5';
    END IF;

    IF p_review_text IS NULL OR btrim(p_review_text) = '' THEN
        RAISE EXCEPTION 'Review text is required';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM public.sale_order AS so
        JOIN public.sale_order_item AS soi
            ON soi.sale_order_id = so.id
        WHERE so.status = 'COMPLETED'
          AND so.member_id = p_member_id
          AND soi.product_id = p_product_id
    ) THEN
        RAISE EXCEPTION 'You can only review a product from a completed order';
    END IF;

    INSERT INTO public.review (member_id, product_id, rating, review_text)
    VALUES (p_member_id, p_product_id, p_rating, p_review_text)
    RETURNING id INTO new_review_id;

    RETURN new_review_id;
END;
$$;