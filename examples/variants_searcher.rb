# defmodule FipV3Variants.Web.CurrentVariantSearcher do
#   import Ecto.Query
#   import Logger

#   alias FipV3Variants.Repo

#   def find_by(_conn, params) do
#     variants = available_variants_of(_conn, params) |> Repo.all

#     #
#     # Magic order
#     #
#     variants |> first_variant_of_lister(1) ||
#     variants |> first_variant_of_lister(4) ||
#     variants |> first_variant_of_lister(5)
#   end

#   defp first_variant_of_lister(variants, lister_id) do
#     Enum.reject(variants, fn(variant) -> variant.lister_id != lister_id end) |> Enum.at(0)
#   end

#   defp available_variants_of(_conn, params) do
#     collection = FipV3Variants.Variants.Variant

#     collection = collection |> where([variants],
#       fragment("IFNULL(?,?)", variants.verified_at, variants.updated_at) > fragment("NOW() - INTERVAL 18 MONTH")
#     )

#     collection = collection |> where([variants], is_nil(variants.price_level_id))

#     collection = collection |> where([variants], variants.on_hand > 0)

#     collection = collection |> where([variants], variants.product_id == ^params["product_id"])

#     collection
#   end
# end
