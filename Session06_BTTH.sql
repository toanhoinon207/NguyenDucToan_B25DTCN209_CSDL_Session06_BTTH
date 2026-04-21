select u.fullName, h.starRating, sum(b.totalPrice) totalSpend
from bookings b
join users u on u.userId = b.userId
join hotels h on h.hotelId = b.hotelId
where b.status = 'COMPLETED' and totalPrice > 0
group by b.userId, u.fullName, h.starRating
having sum(b.totalPrice) > 50000000
order by 
	h.starRating desc,
    totalSpend desc;