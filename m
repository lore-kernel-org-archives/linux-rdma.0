Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501275;
	b=X75HvsoV7EO0CW28ciaPuqsQJDXZFWXLc71lJGD9gNDeYMTs2NpBV83Lu69eIcVrHkxZ
	 cwlXm7ojK3kAnP3UH/bK+3O4JAe4ULCdI0oXp+Hj2qZjr+L5RXuT+Scf4WzcwQNCwRk47
	 Za7nMcI+PMWLgO2ukUarRVCCiNexhMM4v/dnPuOqrhq/Tj3wP7P8QnR5+HVGRtPCeXeg4
	 YNWVvydFrrZLbjbY7KaxrREQ/LeeSlSmUaYjZciYEAks1qlO3sW7XcudjPlSqTEXCVJtC
	 KzfOTIwXxT2AqfchjrVs3OmXrcDttuvapIDVng+j3UROPgwRGIRtlHDM9bX1r580r4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501275;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=P/kIornzLooORofru6JhJGtPXISpwRbBlCl1MSUExFw=;
	b=SlHqaUKZnn+6bm3yvmvuW1hIeOij/VgkUNIzmlBkCS9x7JD6VxLG6hU7FHpx3MPHAC57
	 GPwhOObbQYqX7FzkrWX2sem5y7tTl6CGAbB376IPVXqv7jmtWo3naZQR5cUoipSoLpzIl
	 49mnE5HTOQb7ewleIMzkXR14Hh6Hy/3FJISpKnUKovT6QwWxDryrK9/1pexUb/tuFNQOf
	 FLQZRLqoH8wqIUgWgIPhP00p4GDHaoqdzYZ2shvcqZK85b5UqEO2f52h3XWSE3OeG0Rhj
	 402xENtPh5ukUuqi/0Ne+jLN3N+qqINXpp2S38F0uRiXilRYVlaba3pzR8uMDe+EYBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y54aAYmh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A00606A31F;
	Sat,  5 Dec 2026 20:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y54aAYmh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796501275;
	b=q3y9tosrL2+hq/c0kiHuJom6YRSich2vTeeb0hqVM6Pds77Nw7+9I1vwFX+nta4/+2/H
	 cKH4E8QvmeRu6D3KXBTWz65NgM4EQTqHzYY5jWYPQOQBG0fibGAIMRGXlBNfyRtLua2Bz
	 b/x2USHxrn0d+0h48N5/XC6foasMsgLQ2VTY8wAiSvf3UE841k+VofcAqPoHu053nNPI/
	 xD6yunbxcvH6VuA7XgK0A+3FJ+V7kE5VK6EhwEHMR7cLd9bEBnjgrgVPDXOrUnbytQGrl
	 5mFr9+60i+4AOKygDQW8Y5JsoAN5mNoVHkt9bLuHIS3ZLEjB4Gx7/+Fc6WpFTUw8kFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796501275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=P/kIornzLooORofru6JhJGtPXISpwRbBlCl1MSUExFw=;
	b=O5vQ4TB+HOu4uWW7aQ3Jeo5uwa0AI76J5bE1zFESY8jSyEPndK7SMveYjQJAV/DB+gAo
	 1azjzT0+jPsDPOfTZ2Wx3vY4i9c27gOjImgMtu7+kNU4pNYGvynJccFudgHZMUCeblZIg
	 rD4lZsCDZ/QKKjCC6mgEqkZQSkl0I0Wra2/1coT5Le4e3StOXoVdt4BJwiVCW4DyhDsSR
	 6Ju6PkyA+aPjQLd4o5ngakPokuu/XoL/T+vE61i1iY3228M/RPS2KZ5ABtkbIHjQqRA5R
	 Pc58Sv1//gXY25e7OG9isgSudIVCWTXumANXjvra2k6vVh72EgRCuYlNpT/m8fzzcew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7B751F0092B;
	Sat,  5 Dec 2026 20:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796501275;
	bh=P/kIornzLooORofru6JhJGtPXISpwRbBlCl1MSUExFw=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=Y54aAYmhPP2nbQOuMJBJegyU/k9qm2ywReqq3D7tA2rurxZUOrJlbs9wIhtZvQYps
	 ss651KfXD2NN4U5idgtOqL1rMqVZjxAj6tEH8EBh6rjRheNu3/eUavky8mOLoyY4sd
	 74TM5D+xCdFuQYjP3JAmp4xFmUQX/FrvEClWScbhWiPy0MMWPBm28r74yRARokQpxK
	 B4GjG9qvNjxgpOF99ou+Panz8AOfRerSjryp5m49AUvXEulbVwg3wuM/yf61rK7ypK
	 zXYUNO8E96GPCjtpWYdr4PjiFY6qOmtGCOHfPRS5jfXOcYqPT1Duz/dNIhZdBk6l1i
	 hosrYlltzP6Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48B1D5046C;
	Sat,  5 Dec 2026 20:07:54 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 05 Dec 2026 20:05:42 +0000
Subject: [PATCH 6.12.y] RDMA/irdma: avoid use-after-free in icrdma_remove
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
Message-Id: <20261205-irdma-612-v1-1-1be6ab2e9d8c@certik.com>
X-B4-Tracking: v=1; b=H4sIAJVuFGsC/z2N2w6CMBBEf4Xss4u0EQj+ivGhl62s0UK6aDSEf
 7fVxLeZk5OZFYQSk8CxWiHRk4WnmIvaVeBGEy+E7HMH3ehO6aZFTv5uMGe0w6HvvW3DoANkf04
 U+PXdOkFXK12/4fzj8rBXcksZKqY1QmiTiW4sSCj6ZZpuWPj+fwDb9gH1CEuhnwAAAA==
X-Change-ID: 20261205-irdma-612-b9477db5f92f
In-Reply-To: <2026110441-support-onboard-d0bb@gregkh>
References: <2026110441-support-onboard-d0bb@gregkh>
To: stable@vger.kernel.org
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Shiraz Saleem <shiraz.saleem@intel.com>, 
 Mustafa Ismail <mustafa.ismail@intel.com>, gustavoars@kernel.org, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Guangshuo Li <lgs201920130244@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796501141; l=3621;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=fEesb8s96gA1PE1XV1ZRNC8oqcXRm5KAcQ64ABK0f2k=;
 b=UHzTHQtil0wqBZUfchn6GQE5DzIlt+oluqf4bjWlULor53+dJS6Jg/Yj0ZbupbFKPwgCoWWER
 tnP0UZenFwTA4psq1L4EL5IQ9Y1+vUMvfgQK/z/u10/5N8k7aTtWb3U
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Guangshuo Li <lgs201920130244@gmail.com>

commit 8a8088b899e4cdfe558428cd6113d45df81625be upstream.

icrdma_remove() dereferences iwdev after calling
irdma_ib_unregister_device():

  irdma_ib_unregister_device(iwdev)
    -> ib_unregister_device(&iwdev->ibdev)
      -> __ib_unregister_device()
        -> ib_dealloc_device()

irdma registers irdma_ib_dealloc_device() as the dealloc_driver
callback in its ib_device_ops. The RDMA core explicitly documents
ib_unregister_device() that when ops.dealloc_driver is used, ib_dev
will be freed upon return from the function.

The ib_device is embedded in struct irdma_device and iwdev itself was
allocated by ib_alloc_device(irdma_device, ibdev). Consequently, once
irdma_ib_unregister_device() returns, iwdev must no longer be
dereferenced.

However, icrdma_remove() currently accesses iwdev->rf afterwards when
deinitializing interrupts, destroying ah_tbl_lock, and freeing rf.
Although the final ib_device storage is released with kfree_rcu(), the
object lifetime has already ended and callers must not rely on the RCU
grace period to continue dereferencing iwdev.

Save iwdev->rf before unregistering the RDMA device and use the saved
pointer for the remaining cleanup.

This issue was found by manual code inspection.

Fixes: 8498a30e1b94 ("RDMA/irdma: Register auxiliary driver and implement private channel OPs")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Link: https://patch.msgid.link/20260914122840.1709743-1-lgs201920130244@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[ adapted to 6.12.y: save the VSI number and keep filter removal order ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
In 6.12.y the Gen2 remove path is irdma_remove() in main.c, and
irdma_ib_dealloc_device() already tears down interrupts and frees rf
inside the unregister, so the only use of iwdev after
irdma_ib_unregister_device() is the VSI number passed to
ice_rdma_update_vsi_filter(). Save it first. Mainline moved the filter
update before the unregister in a separate IDC refactor (c24a65b6a27c);
this keeps the 6.12.y order.

Tested on v6.12.120:
- x86_64 allmodconfig W=1 build of drivers/infiniband/hw/irdma/main.o,
  base vs patched, no new warnings
- booted base and patched kernels under QEMU/KVM with ICE and irdma
  built in; both registered the InfiniBand class and the auxiliary
  driver. There is no ICE RDMA device in the guest, so the remove path
  itself was not exercised at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/infiniband/hw/irdma/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.c b/drivers/infiniband/hw/irdma/main.c
index 3f13200ff71b..7ec58c467e42 100644
--- a/drivers/infiniband/hw/irdma/main.c
+++ b/drivers/infiniband/hw/irdma/main.c
@@ -213,9 +213,10 @@ static void irdma_remove(struct auxiliary_device *aux_dev)
 							    adev);
 	struct ice_pf *pf = iidc_adev->pf;
 	struct irdma_device *iwdev = auxiliary_get_drvdata(aux_dev);
+	u16 vsi_num = iwdev->vsi_num;
 
 	irdma_ib_unregister_device(iwdev);
-	ice_rdma_update_vsi_filter(pf, iwdev->vsi_num, false);
+	ice_rdma_update_vsi_filter(pf, vsi_num, false);
 
 	pr_debug("INIT: Gen2 PF[%d] device remove success\n", PCI_FUNC(pf->pdev->devfn));
 }

---
base-commit: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
change-id: 20261205-irdma-612-b9477db5f92f

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


