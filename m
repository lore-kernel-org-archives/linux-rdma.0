Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798289787;
	b=a0NIbqEqx0GrhKJXVlKoDzqeJ6nSs9NaPtCJDjKJrBuGvHFEpn8EI2nfJINN3rqpa40r
	 1v8d9eXqpPqbbWxJmKI+PAlDvlj+dLaI130kzpcV9lCrfRFpnCiLtjGm4anc4kkQTvCNK
	 LxxdvflJdOz6exkJBW8veaxzVMYoc9d/I5l62k65FgIDRvBd0x/l9bJQws4ZQelzRUc+n
	 tAHLDz146IB9CUZ5r+IVevYEgLDpSDOVaDfNhNrJzMSrOfQ/EAaoc6D8zGOM2SG77kaXA
	 vNQHB7A4s6rGoiA7N/kd3cylIUqgsRPzZhBPuthmjrYB5t+voqaViPqw7UrBjCVoyCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289787;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yn/aGE9+9in3Ktjd0mf4q9iWiesq+TstX+S/b8aAWZw=;
	b=J99gYD9jN1WR9ojxVP4fj9ogF990jRo8FIQpq9hUrXhVEz6bV/nFW9fMnEnkSri3AYOm
	 i0La6FGTn/1qOhS1474yQTYnnHFHPaKd11bo3YY/VV65yiTIYkgkKrL/E9JbxWu2LBhiL
	 GdpngJ4rdFxBByyxTOTRdzsCbn1HJ8ki4qmhdQFq605C8HM66Sod8TR7Q8OFYKPamJjI/
	 0DROR/XCvzP33byw1+Z8BMWnLnglBSgiF48+le9I860Zr7Gonm6FrDSCnQZ4GrGLmXHEw
	 NyLUmeSDSTq5AV/aw+6YAcMkzjnCQKSws5uZUk9UVpMyIVKiTIf1f1GrODWBFnyNXuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgXzd+r4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26961606A323
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 12:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgXzd+r4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798289787;
	b=m8/zxZjpmLU7qzPG9bo2jJlw0z849L1njvGJcLLWnaJNcykFuYGrB2o42v7JuANiJDzj
	 0a4fMAum2KhfpjQmb51Uhsm5ZAjR5thp0KqJp+iBnyfZpm/XCDJiBOquZ5nLasklHqmuv
	 f3hKOqyYxmMoc4XvjEvFoKvUp8iDK8lq3O7qQc1gkynZJniKNqY2wwOJmtg/XbJzEegiV
	 5oBvuMeFiEMC0XfO804edpimzXGRFlkwiNMVmAXGp555ioBq/3Ta5fubHqvMA3Up9aHzL
	 hkit8B99csF3ifXyyKBZltsi4r3CCHq1o8quX+4EnDL4v+M4vTLkwuCWEUzWSuY2Ssg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798289787;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yn/aGE9+9in3Ktjd0mf4q9iWiesq+TstX+S/b8aAWZw=;
	b=yAxkq1WBHIHV8lgd+J/qqbx+OOMChqnsfr9Wk4t3bsioGQwiaRT8nEzAROebImU2rUt+
	 zL7hbXLpS8WHNYENDOmAfjRWyOvPy328bIcNHq1HYuD6Q1gyT7GR7I+3D9UZR8H4M2Bgo
	 DE3bBHzo7jQTJiscu2xR0Es41N5cxFU91OzKtEzMqJWMT4wl5lvPLCO6syzaV4Pt59rd7
	 LZg1U8Fchlp8SnFt5oVFycTQkGglItjepNEyMR30Cl4tUnSIfRESIVg4K80yReFAsSwMM
	 qbKn/PZUm1YgdGJRKFXWZkkFg1BzvcNXE8V1aCkLYFQjWM6PT6jyg9/n+o5T35cochA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 447341F000DB;
	Sat, 26 Dec 2026 12:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289786;
	bh=Yn/aGE9+9in3Ktjd0mf4q9iWiesq+TstX+S/b8aAWZw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TgXzd+r4J5L+dgO+f65QrvM6aDr4Q2OgTG1NfU9Fx3cwUKkSHQqUl7F5H6DbmicqO
	 3W9tW8Ji2hW4pxdPjQ4ox7bSqW24gnl/Xlt68Eh0YoIQbSeclvux11eu6ksBINK6Fa
	 GMhh+zADZKM1Nw0ogUM/zwUVk/T8D1foW1n+1qbiIKWMml2SmH6EQQQ5RucHgJ5s5j
	 i8I0nnGOHicaliE2wmW01nsHto6IvxbIIqsd7DoTfrb0lvAsDd7wnY/yq8ZDnNp+ru
	 px8y5U3MLU53eNfiBA9ptyVnSRF6b6Qh9tBS6VMKEteaWJi31WU6aLHBk2XU6jeXkK
	 takN/EpEKBMFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2A2957CCA;
	Sat, 26 Dec 2026 12:56:25 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Date: Sat, 26 Dec 2026 14:56:08 +0200
Subject: [PATCH v3 2/2] RDMA/rxe: Return -EFAULT for an invalid MR lookup
 in copy_data()
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-rxe-send-queue-errors-v3-2-9ea40b0f9b97@tasoulas.net>
References: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
In-Reply-To: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1819;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=erRN/ijR2X5mnlDRW1hwY9jc6Q3nJX1fkwBNdLjfaTM=;
 b=owEBbQGS/pANAwAKARVCOlepmNphAcsmYgBrL7l3RGMbIbs2IqgK/jfETDnry+8abgj7O6wei
 rG5WDBUmh6JATMEAAEKAB0WIQR8geq5m2E+AMjp+NsVQjpXqZjaYQUCay+5dwAKCRAVQjpXqZja
 YRQ+B/9lfTYF0hp3r+OO838/OcGjineSSUHORUSahmEKJMxh6kHrDqbDgYSB6zKGkP0qeHaHQMW
 epsfbCk9Cxf6WlFTJmrENx+bjnye8IjS7xg9ySxwonkZ+5Qf5bE5LEGSSa4QA2kAmssnAnnr8Oc
 lB5eiA+aC9OL7C7WyhKEE57On6PeAcqcZU2nn3qK2x54plzeJAHHf/xKu/0yzYGRVLBcnWn5Zqw
 loEgsMzBrO/eAbfHS+yjxYgJ/OjTjPmuikne2ydyzFp/FO24nvVYycoNt0E5peua29OV+59Zrzt
 YliqHYbeteBc/PVdkZav6YAOhydFyh+YoHAD5UX6xfb327gr
X-Developer-Key: i=vangelis@tasoulas.net; a=openpgp;
 fpr=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF
X-Endpoint-Received: by B4 Relay for
 vangelis@tasoulas.net/DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF with
 auth_id=1991
X-Original-From: Vangelis Tasoulas <vangelis@tasoulas.net>
Reply-To: vangelis@tasoulas.net
Content-Transfer-Encoding: 7bit

From: Vangelis Tasoulas <vangelis@tasoulas.net>

An lkey that does not reference a memory region valid for the
operation is a Local Protection Error (IBTA spec 11.6.2), and
must be completed with IB_WC_LOC_PROT_ERR. rxe_requester()
already handles this by expecting finish_packet() to return
-EFAULT, but copy_data() returns -EINVAL for an invalid MR
lookup. This sets the WQE error status to IB_WC_LOC_QP_OP_ERR
instead of the expected IB_WC_LOC_PROT_ERR.

Fixes: c1a411268a4b ("RDMA/rxe: Move local ops to subroutine")
Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

---
No changes in v3.

Changes in v2:
- Add 'Fixes: c1a411268a4b' in the commit message.

v2: https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-2-1f7e227d54ba@tasoulas.net/
v1: https://lore.kernel.org/linux-rdma/20261219190033.1659786-3-vangelis@tasoulas.net/
---
 drivers/infiniband/sw/rxe/rxe_mr.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mr.c b/drivers/infiniband/sw/rxe/rxe_mr.c
index 4b111aad4f4d..f84a1a27a9eb 100644
--- a/drivers/infiniband/sw/rxe/rxe_mr.c
+++ b/drivers/infiniband/sw/rxe/rxe_mr.c
@@ -442,7 +442,12 @@ int copy_data(
 	if (sge->length && (offset < sge->length)) {
 		mr = lookup_mr(pd, access, sge->lkey, RXE_LOOKUP_LOCAL);
 		if (!mr) {
-			err = -EINVAL;
+			/* IBTA spec 11.6.2: an lkey that does not reference a
+			 * memory region valid for the operation is a local
+			 * protection error; rxe_requester() maps -EFAULT to
+			 * IB_WC_LOC_PROT_ERR.
+			 */
+			err = -EFAULT;
 			goto err1;
 		}
 	}
@@ -468,7 +473,7 @@ int copy_data(
 				mr = lookup_mr(pd, access, sge->lkey,
 					       RXE_LOOKUP_LOCAL);
 				if (!mr) {
-					err = -EINVAL;
+					err = -EFAULT;
 					goto err1;
 				}
 			} else {

-- 
2.43.0


