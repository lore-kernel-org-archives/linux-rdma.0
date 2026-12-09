Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829838;
	b=SmviSmcSumqMTRWv54RK8V/44IYdqM4DOYfY/bievBoWUD5xn9QB5mMGsoEiDwY5C2Cb
	 PQOpn7KIS/mbyLWVSVbrI4kurXxBH5KoYMc6ZnOAqVeupy2ngZc2yQjdMbkkz5t1Wgzy6
	 hVZhgMFZzhrXEedQfx+74uBX2SyN4xu6MCeB9jkEd3F3xKCVAGBZNxTZy3CueCm7rWqHc
	 7fYbFedBwruh3g9GkhM+q2caAXsdMtQ5dS5LFyr+5BqeCS7K7NFCjEPFhY/Bx42CJsTMz
	 /HUciGaO/uWHVc02OiaKFDvA/cz1g/3QJSQMk7CjIVoAMiaJ8twl03DAnb8CK35Micw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829838;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=j5Ybb36QR7dKsJ5k+kDRl25WSYpYaPjCZ2sSCSdktrQ=;
	b=cNPZbitUC+e50Aele8lZ2YcdZ+xJpttKCxOwfP+NwMRymZZfXtvi9BEs/vxrUuED0aVX
	 gML5Rd9W0TgQ+g5GFxT8YLG6+kv91w1VsZ3Uxpl5Hi4mHDLiuUv0dYRMBHanZv24uKNtU
	 4sht2qJo3Vg28N2fEjSfUnzgMWO/mg7HwqL9a3slO84482hZZIQoeoy7nWsh04ozFNkTk
	 L7VAfee7cAn+BTIl3SO0xVw+1lzlBQBJXQ44zfDxQdGLnWOKPfygbT6Kxg/qZikM+sDO7
	 rtOKxoxNx/I7KTNVKcVgaWqI4PLYlACyKOjFzrH0vo/EBbxMMuo0IZ2iI3l4Ho0NuIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1fnmoBK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC95A606A32F;
	Wed,  9 Dec 2026 15:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1fnmoBK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796829838;
	b=0CE+eF2nrxIcbDjKTDK8miGJdjBuwxR75KJ2PYcvyFRt1zSjGe/t1qPNtxG7QOuBI+ok
	 qKlyYoG987tQUGK4dzSRI5VrsAXeromtjHrDiF0sdDMYoDMxj4AgO+8u7WcfbLRUaQnnt
	 m/VGI4ZA/vOCjk8m6yr90EwENSE3A+LuuqjEBfN1INckd864O8R8/epvKgt7RBCrQiz4O
	 xj+yd8EAbpjy8+iXLOi/MU95FmF0VvgIWYivprcyfEoQTJFKBrBpnw4vdZLQWpeMrE+BC
	 Pig4MkqgbaUGb6WaLvmRG0KcK/LCXCkBm/GFM4Pl4+qV5wsouctc+LQTLjgJ437MH9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829838;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=j5Ybb36QR7dKsJ5k+kDRl25WSYpYaPjCZ2sSCSdktrQ=;
	b=ofG+RMZy28l3JsLtKn0AmsCn7iBOo1Pnkto94yhn3/GM9qP/XpzvMCtewYVN4IpmzVzU
	 cgeX7vXnSgHfyi/NanNCobxQ4Hqp+m9KSDk+JE4p1DSe/cMAxZdWZE8XNAfaz45npMGEv
	 CkAGA53jUp28DG3omlXEK8KFqQkujTVFMTafShmk4+lijQ0UKouQENtJc+w/AqZMYUg34
	 N5EiHpwsFRFrAhVuUxNeQdzeesAusIT2gXxYV7tHTDAlucAiIZcdzOiyFqrMUUa8bqM3l
	 GLTzoUzpbLMP/mJD00SEUqKPacaC82VT2H8/KaAanguQt7eiZT8ZXdupseYVgEmb12Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C33451F0092B;
	Wed,  9 Dec 2026 15:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829838;
	bh=j5Ybb36QR7dKsJ5k+kDRl25WSYpYaPjCZ2sSCSdktrQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X1fnmoBK/FRpp2JZZo1cSVnB4nI8zUkMEQuWslFaEUelw6Ifyxsq2MvnqkMUcjGtc
	 RsWlU0gcl5CMK2hDOHZRPq4eXugnNlJmDpHwBqvx17xVGBwd5JieEHxVwhNjIGsYx9
	 ZNtm400eECRRs7+xBq1e7MlS+uFw7UwCsnhjqs3N54sc+9SbeXGL/d2ZJpDcWdK5lw
	 grriuESpCepDupl4qv7+ZHh42gsd7G/HfUnlppALr828+Sq8wpC9wo0z5bRV5QqSr9
	 E8ktWb5DuZFJ6fig188KVvEKuxie4WI+/wlIN/VjYHBSdf2SXgM4CauipOOIShW5LP
	 Q+vpFaeP6hnWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 428C0519ED;
	Wed,  9 Dec 2026 15:23:57 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:23:56 +0000
Subject: [PATCH net v3] net/smc: deregister the MR when SG mapping fails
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAItyGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eLcZN3cIt0Ug7TklGSLNJMkM1MloOKCotS0zAqwQdFKeaklSrE
 QweLSpKzU5BKQEUq1tQAgZgJrbwAAAA==
X-Change-ID: 20261209-smc-mr-d0fcdc8f4b65
To: dust.li@linux.alibaba.com, mjambigi@linux.ibm.com, 
 sidraya@linux.ibm.com, alibuda@linux.alibaba.com
Cc: linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, pabeni@redhat.com, 
 kuba@kernel.org, guwen@linux.alibaba.com, netdev@vger.kernel.org, 
 linux-rdma@vger.kernel.org, willemb@google.com, vulab@iscas.ac.cn, 
 edumazet@kernel.org, horms@kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796829836; l=3091;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=LyuQ/eQofKvnPTccYmHQ5xf2uA4gr3TYqVeTr42vJF0=;
 b=7wH9CiJI9Z0Lg7XZQ0PCkLbSli/trRomzw3kj41nl9LJu62F5FZPvUIfXKtYnAc5BTY3iM1+/
 13qMq5UHsjBAtCGgceUrgbnideBWwRBPBcwPhoASDn+v9z72H027y1x
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Wentao Liang <vulab@iscas.ac.cn>

When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
smc_ib_get_memory_region() returns -EINVAL with the memory region
still allocated and its pointer left in buf_slot->mr[link_idx].
The caller only undoes the DMA mapping and frees the SG table, and
because buf_desc->is_map_ib[] is set only after this function
succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.

The stale pointer is also harmful: a retry takes the "already done"
shortcut and treats a memory region that was never mapped as valid.

Have smc_ib_map_mr_sg() check for a full mapping itself and return 0
or -EINVAL, as smc_ib_buf_map_sg() does for the DMA mapping, and
deregister the memory region and clear the slot in
smc_ib_get_memory_region() when it fails.

Found by code inspection. It has not been seen triggered.

[Suyuan: let smc_ib_map_mr_sg() check for a full mapping, as Dust
suggested]

Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v3:
- smc_ib_map_mr_sg() now checks for a full mapping and returns 0 or
  -EINVAL, and smc_ib_get_memory_region() deregisters the MR when it
  fails, as discussed with Dust on v2.
- Drop the Reviewed-by tags from v1, since the code changed.

v2: https://lore.kernel.org/netdev/20261207-smc-mr-v2-1-84586876eece@gmail.com/
v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.ac.cn/

Compile tested on x86_64 (W=1 and sparse, no new warnings).
---
 net/smc/smc_ib.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
index daaa8a72da90..dfea999a564c 100644
--- a/net/smc/smc_ib.c
+++ b/net/smc/smc_ib.c
@@ -714,29 +714,36 @@ static int smc_ib_map_mr_sg(struct smc_buf_desc *buf_slot, u8 link_idx)
 			      buf_slot->sgt[link_idx].orig_nents,
 			      &offset, PAGE_SIZE);
 
-	return sg_num;
+	/* SMC protocol depends on mapping the whole SG list */
+	if (sg_num != buf_slot->sgt[link_idx].orig_nents)
+		return -EINVAL;
+
+	return 0;
 }
 
 /* Allocate a memory region and map the dma mapped SG list of buf_slot */
 int smc_ib_get_memory_region(struct ib_pd *pd, int access_flags,
 			     struct smc_buf_desc *buf_slot, u8 link_idx)
 {
+	int rc;
+
 	if (buf_slot->mr[link_idx])
 		return 0; /* already done */
 
 	buf_slot->mr[link_idx] =
 		ib_alloc_mr(pd, IB_MR_TYPE_MEM_REG, 1 << buf_slot->order);
 	if (IS_ERR(buf_slot->mr[link_idx])) {
-		int rc;
-
 		rc = PTR_ERR(buf_slot->mr[link_idx]);
 		buf_slot->mr[link_idx] = NULL;
 		return rc;
 	}
 
-	if (smc_ib_map_mr_sg(buf_slot, link_idx) !=
-			     buf_slot->sgt[link_idx].orig_nents)
-		return -EINVAL;
+	rc = smc_ib_map_mr_sg(buf_slot, link_idx);
+	if (rc) {
+		smc_ib_put_memory_region(buf_slot->mr[link_idx]);
+		buf_slot->mr[link_idx] = NULL;
+		return rc;
+	}
 
 	return 0;
 }




