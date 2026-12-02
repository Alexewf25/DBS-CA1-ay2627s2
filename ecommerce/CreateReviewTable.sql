CREATE TABLE public.review (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id integer NOT NULL REFERENCES public.member(id),
    product_id integer NOT NULL REFERENCES public.product(id),
    rating integer NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text text NOT NULL,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);