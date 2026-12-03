Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796277193;
	b=CS42+VBMOaEoa+Q4KLo9YRq8JbjFpz7GAp99NX4BSnzUrhPkVg2fHl6b1Q/SlIhjFqS4
	 Bzd1oGLZ53Xb76IsJuMduGmFjOlWD1NePBcluKeOTwNBuV7keKqrRDBJp+Fjk/ZCYo5+W
	 dBH0zSzMItky3I7vE/6dfFA0/dbUkx60kY8j/5RewtIhTLnh2ptqnbhosLiSmXd7nkZ+q
	 QdYhhGvZDsAbxSRa/2/Wn4DwlFchvt8JP7mD/sMDhlZ2FuF+jdlApU1TGvHjlmMiVjOde
	 2wBqirNbaJ7WChCcR1TWwY02i80mz7LpppWpKC0klI5bH0V/vrYE0pS1v9GknKXX9Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277193;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QXEma1kG48Awbh8BimIgxu+ChmYaQdLyqyo9mN2d1Ck=;
	b=r7xQmCAqnNoZo59FlXFU0FHw4bWRC+cQby/OoJ/cwPM896B0ZiTtHhwuNi5AXHp0thVf
	 3rJvrDebNF7aw8zbnBXqHReyyGE2cuGDPb6y10i0G4Y0uwHEfHGkEdaH42SKoybLAEg++
	 Ll9DDSIzZq0IF2XERPZsGQKEn+o379NYv6Ynp7bBLtRpIB/W2zoLLcgsqlrLwe1QQYkJp
	 mg0ddSPaVeTsj8XHBC18aJNdwVz0O4m1LMxDFXRBzl9ikWaLBtOdCZuKhKkIvc/zbPJ5Q
	 5Ok7i72DiesVh8R9KiG+1gdzL9E0JDYfgdGfrNDKLwd6F0RpHLmg3Pa1vL+mjsNejUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHpJfa7o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54A8606A322;
	Thu,  3 Dec 2026 05:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHpJfa7o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796277193;
	b=fFnAp9ezmYE5/gDTsGC/uQ/W/REDcpnjT6hqsntRdffEI2ds4sR01tok7vDuiqE8Xp9L
	 PnMoVrU9olC8z1yLwY9YDoyAKwlng0oRChRqmd/Wsv2OhFOuTJ2FVPVozjWeeIoIInqgJ
	 Ta8bQbBtYADjprCZ3drycjA5+XGBBz3Qz4elhbbxVFv3AvJKjLG3bH4r7pFkcBCkETCF7
	 JByCjIySv3oz8hw/+6bteAxM8gJ4i1cAOmpSoAciiiEZdqKO7WqrZzopx+O/vShoeAzru
	 khVC3Cq1FWTQpHOrvFo9I4YfCW24MsaEy+H0ycg6f9PXj6EE2VQpVuOhtCjCBycOodA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796277193;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QXEma1kG48Awbh8BimIgxu+ChmYaQdLyqyo9mN2d1Ck=;
	b=lDnm7c7jXgJRna/JxWSojc2lz5LBg+j0BAfhqQMifQoS31cppXu4xsc5enPhlq2oBBy8
	 2SHI2NFOZmDdMi7Wa5nNEXS7llhZQi3NdqPQqWTk7NU98wuYyuJONMy2Gsd31MM/CQgaw
	 xx+mbwc3KcXn7PGGn5ZBaNwE2zDR7nI2N6HQ8446daBJsFPp0/RRNjKqqJFPMqd4l08jl
	 7bYdXOW/vlqTRsi8Y/B43E0UaxrxWj2v8XSaE9c2Yxj193rn/j/2IvtkTBNfLSxmQIElI
	 T1grOJYkl0fqn0G2gCEyYBG4lVxfEC21DDuBsI983lzNBxHVLjxHQCP4G9A2IaTrH1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B79D51F000C1;
	Thu,  3 Dec 2026 05:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796277193;
	bh=QXEma1kG48Awbh8BimIgxu+ChmYaQdLyqyo9mN2d1Ck=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DHpJfa7o0RgAN5a5l9MpTvwQQ5XDVk+4qlPpGm5OlPSvO6yf6ktz4KUxDaoDUFxEi
	 rJV/vK+KzXnvdynFHMJ/4i9AOggU5jBRGu1MPnCDgP0ziA3PccAO23+Q6SkbleXD9E
	 9JJqOeOv4XLnDLNeJF3JYHbgDaraarqo9lHZK5T2x0EDvLy5Oa6hVChAka8TcOxN59
	 glyK4X0aGsGCEeriTLuioe8kmpR/IdwxIFLLKEMzu/Szo+BAtADZ35oFNjl2Xoc8Ve
	 LWxCkeGFUJDDYU99pMN/wvQGmSxCJ5lZrAQJ7pOhL0aY/2o+04Of+Ucc2aWX2auK3C
	 vIgFWOGa2PkXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A3594F7FF;
	Thu,  3 Dec 2026 05:53:12 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 00:53:12 -0500
Subject: [PATCH net v4] dibs: loopback: reset the client id when the owner
 unregisters a DMB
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
Message-Id: <20261203-b4-disp-b330a4df-v4-1-bafca73822d0@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMzQrCMBAGX6V8ZxfWJBbxVcRDfra6HmLJVhFK3
 92oxxmYWWHSVAynYUWTl5o+aoewG5BvsV6FtHSGYzfuHXtKgYraTMl7jqFMxDEdsnfhyGVEz+Y
 mk75/yzOqLLj8pT3TXfLynWHbPlfvW+x5AAAA
X-Change-ID: 20261203-b4-disp-b330a4df-0ab5c32480d6
To: Alexandra Winter <wintera@linux.ibm.com>, 
 Dust Li <dust.li@linux.alibaba.com>, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, 
 "D. Wythe" <alibuda@linux.alibaba.com>, 
 Sidraya Jayagond <sidraya@linux.ibm.com>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Julian Ruess <julianr@linux.ibm.com>, linux-s390@vger.kernel.org, 
 Wen Gu <guwen@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
 Wenjia Zhang <wenjia@linux.ibm.com>, netdev@vger.kernel.org, 
 Simon Horman <horms@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796277191; l=3715;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=rx/BIbAOfzFyvtPFhEbbmKHe7k8VOZT25wIKuqX2Y1E=;
 b=EdImmJ1Lhn4PlgHIgp6qZWro2nUfpQnwoSk7xltUIlwjEmAF2HMKGRnVh1FH0Q2DkiTeA5ONA
 nYqQAid+wN6AUxncItI9Bja+YZYgU3WvzOBefJsmooQ2HhrGiUvWMFh
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

dibs_lo_unregister_dmb() resets the DMB's dmb_clientid_arr[] entry only
on the last put. If an attacher still holds the DMB, as when an SMC link
group is freed while a peer is still attached, the entry stays set after
the attacher's dibs_lo_detach_dmb() frees the DMB.
dibs_unregister_client() then warns at rmmod smc and returns -EBUSY,
which smc_ism_exit() ignores: smc stays in clients[] and dibs->subs[],
and a later dibs_dev_add() or dibs_dev_del() (rmmod dibs, ISM hotplug)
calls into the unloaded module.

Reset the entry when the owner unregisters, before its put, as
ism_unregister_dmb() does. The index stays allocated until the last put,
and the attacher's writes no longer raise an interrupt for a client that
gave the DMB up.

Fixes: cc21191b584c ("dibs: Move data path to dibs layer")
Cc: stable@vger.kernel.org
Reviewed-by: Alexandra Winter <wintera@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v4 is 1/2 of v3 alone, as Alexandra proposed [1]. 2/2 ("net/smc: do
not reuse the DMB of a nocopy device") is not in this posting: the
question of the reuse pool is open, and Sashiko flagged a stale
descriptor in 2/2 [2]. This patch does not depend on 2/2.

On net, when a link group is freed while a peer still holds one of
its DMBs, rmmod smc warns in dibs_unregister_client(), with the DMB's
entry still set. With this patch alone the entry is reset, rmmod does
not warn, and smc loads and connects again. x86 KVM guest, KASAN,
v7.4-rc2, with net/smc and drivers/dibs from net built as modules
with test counters; a test-only knob cut the 600 s link group free
delay to 3 s. Not run again for v4: the patch is unchanged, and so are
drivers/dibs and net/smc on net since that run.

Test patch and logs on request.

v4:
 - 2/2 left out; no change to this patch.
 - On net c1c39137dcc3.
v3: https://lore.kernel.org/all/20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me/
v2: https://lore.kernel.org/all/20261114-b4-disp-4e6374c2-v2-0-3b7050bddef7@proton.me/
v1: https://lore.kernel.org/all/20261113-b4-disp-19244662-v1-0-39b256b70ca7@proton.me/

[1] https://lore.kernel.org/all/25c88570-8cd6-4058-b82e-cde76dd6cac8@linux.ibm.com/
[2] https://lore.kernel.org/all/sashiko-outbox-239731@kernel.org/
---
 drivers/dibs/dibs_loopback.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/dibs/dibs_loopback.c b/drivers/dibs/dibs_loopback.c
index 44a2e74c2efc..566e61a013d0 100644
--- a/drivers/dibs/dibs_loopback.c
+++ b/drivers/dibs/dibs_loopback.c
@@ -138,6 +138,13 @@ static int dibs_lo_unregister_dmb(struct dibs_dev *dibs, struct dibs_dmb *dmb)
 
 	ldev = dibs->drv_priv;
 
+	/* Reset before the owner's put: after it, an attacher's detach can
+	 * free the index for a new DMB.
+	 */
+	spin_lock_irqsave(&dibs->lock, flags);
+	dibs->dmb_clientid_arr[dmb->idx] = NO_DIBS_CLIENT;
+	spin_unlock_irqrestore(&dibs->lock, flags);
+
 	/* find dmb from hash table */
 	write_lock_bh(&ldev->dmb_ht_lock);
 	hash_for_each_possible(ldev->dmb_ht, tmp_node, list, dmb->dmb_tok) {
@@ -155,13 +162,8 @@ static int dibs_lo_unregister_dmb(struct dibs_dev *dibs, struct dibs_dmb *dmb)
 		hash_del(&dmb_node->list);
 	write_unlock_bh(&ldev->dmb_ht_lock);
 
-	if (last) {
-		spin_lock_irqsave(&dibs->lock, flags);
-		dibs->dmb_clientid_arr[dmb_node->sba_idx] = NO_DIBS_CLIENT;
-		spin_unlock_irqrestore(&dibs->lock, flags);
-
+	if (last)
 		dibs_lo_free_dmb(ldev, dmb_node);
-	}
 	return 0;
 }
 

---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261203-b4-disp-b330a4df-0ab5c32480d6

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


