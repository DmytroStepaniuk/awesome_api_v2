defmodule AwesomeApiV2.Email do
  use Bamboo.Phoenix, view: AwesomeApiV2.EmailView

   def welcome_text_email(email_address) do
    new_email
    |> to(email_address)
    |> from("dev@mlsdev.com")
    |> subject("Welcome!")
    |> text_body("Welcome to MyApp!")
  end
end
