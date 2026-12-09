<%-- Sent once when a collect order is ready for pickup.
     Rides core's shared shop-email shell (SilverShop\Includes\OrderEmailHeader / OrderEmailFooter), so it has the
     same header, footer and look as the other shop emails; overriding the shell restyles them all. --%>
<% include SilverShop\Includes\OrderEmailHeader Modifier="ready-for-pickup" %>
                        <tr>
                            <th class="silvershop-email__title-cell" scope="col" colspan="2">
                                <% if $SiteConfig.ShopEmailBrand %>$SiteConfig.ShopEmailBrand<% else %><span class="silvershop-email__brand">$SiteConfig.Title</span><% end_if %>
                                <h1 class="silvershop-email__title"><%t SilverShop\ClickAndCollect\Email\ReadyForPickupEmail.Heading "Your order is ready to collect" %></h1>
                            </th>
                        </tr>
                        <tr>
                            <td class="silvershop-email__intro silvershop-typography" colspan="2">
                                <p><%t SilverShop\ClickAndCollect\Email\ReadyForPickupEmail.Intro "Good news: your order is ready to be picked up in store." %></p>
                                <% if $Order %><p><strong><%t SilverShop\ClickAndCollect\Email\ReadyForPickupEmail.Order "Order" %> #$Order.Reference</strong></p><% end_if %>
                                <% if $StoreAddress %>
                                    <div style="margin:14px 0;padding:12px 14px;border:1px solid #e5e5e5;background:#f8f8f8;">
                                        <% if $StoreName %><strong>$StoreName</strong><br><% end_if %>$StoreAddress.RAW
                                        <% if $StoreHours %>
                                            <p style="margin:10px 0 0;"><strong><%t SilverShop\ClickAndCollect\Email\ReadyForPickupEmail.OpeningHours "Opening hours" %></strong><br>
                                            <% loop $StoreHours %>$Days: $Hours<br><% end_loop %></p>
                                        <% end_if %>
                                    </div>
                                <% end_if %>
                                <p><%t SilverShop\ClickAndCollect\Email\ReadyForPickupEmail.BringReference "Please bring your order reference (and ID if we ask for it) when you collect." %></p>
                                <p style="margin:18px 0 0;color:#888888;font-size:12px;"><%t SilverShop\ClickAndCollect\Email\ReadyForPickupEmail.Fineprint "You are receiving this because you chose to collect your order in store." %></p>
                            </td>
                        </tr>
<% include SilverShop\Includes\OrderEmailFooter %>
