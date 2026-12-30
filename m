Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662776;
	b=J1KEzmgxwgI3DE2ATrq3vcUV5IEdY4lNJqv9MB0FVbKLqz94GKNVEKuknd1V48a2xGz0
	 ogO0H1kNJvJVej+QpWMSUaaEQBd8Ilu13BHZ6PVMSM+RN2CbKatIW92beWe2ZfuK0KWZ5
	 YpjrsKe5DsUyEARptqIdYu27EN96xDeoC1Hy0hUIn/x4sXdjYxg1my1aHlmvU2qT2GSay
	 pl3F+9YvgUk+lBJUJF4T4cjZXlmpiIg/bRmeDTH3n9XHELjv0IqJhRXqWTwwcfg9eEDKQ
	 /PAtOOSk4nUhWd8rz+rNet9Xq3yqTBbxEecHXS9V+DLN0f4jYg7gEXGagRKOLSC4UUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DHyeL+qbfdCs4Z482m1m41eQ47Oe3pBWElEGsZWXTj8=;
	b=d3sPhX5vjXLQUskt+JcrNyM/J5qP5jK6lBf0KygAMCwpgrQ1qprZUlB5J7bCVTNwt5UM
	 2ATpRJSiTp5vH0Ko5L63wBnK1DqMyDIm5a9/UQToUm3n0jhrHc27/a5oymwFJxljdOGkm
	 GUh3y0hIh5aI5PV3feqTz4oUOs8aIHKbciLdsxrka/xYBB1PGrwQaNFgkTCgy/t1sro/z
	 +GxBtbR2hZyFHb+bAA0qFS3tRXLDkjz12vJLgSS9koucH77kKEoZP2CEAy9jG7+Vm0him
	 nGFrw9dGFkUh8XyP1KhhwcRPgy/c2CuS/mSa+JwS3rWoO2B3VDgEhKXgYE0UphOJwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNQqceNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCF5606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 20:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNQqceNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E8D1F000DA;
	Wed, 30 Dec 2026 20:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662775;
	bh=DHyeL+qbfdCs4Z482m1m41eQ47Oe3pBWElEGsZWXTj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dNQqceNRJBUifRChBvuAVMYCHjYNtXcbdN7194sTXGCIVJastSOWkkKQbhvo4mIV1
	 KYB8A0TmIpd7TKSe2kYOXr56KnHlzA1ZTyaZYXGpZIK4MvFe+aeILIxuaMSZRjV9Hb
	 ityssdabzFXZSwe0MTK7J21wSRuKcITblVszE8z0oeuTh1BCV4frFlgpdIFT1t235+
	 MqqduLoMbuO+dmBOQvozsGgRGEeeeEULZznqb5GXpuvu0u8OT/e+OKTjJKr18YSsne
	 kN9wAtqjF59OSdXagDf3ETdMIiBeXXgruBDmQ7mHOHT959Shoh58OCCpXvbuBKgr5b
	 sHv0Xl2hVwIAQ==
Message-ID: <sashiko-outbox-293295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] bnxt_en: avoid en_dev_lock and bnxt_re_mutex
 deadlock in ULP stop/start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229203229.96133-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229203229.96133-1-wang-p23@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:32:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bnxt_en: three-way deadlock via BNXT_STATE_IN_SP_TASK in ULP
  stop/start
- [Medium] RDMA/bnxt_re: dangling en_info->rdev after bnxt_re_dev_init()
  failure
--

commit bdb83b931d3d71ce81f543884c15f11022d24b6d
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

bnxt_en: avoid en_dev_lock and bnxt_re_mutex deadlock in ULP stop/start

This commit acquires device_lock(&adev->dev) in bnxt_ulp_stop() and
bnxt_ulp_start() and releases edev->en_dev_lock before invoking the
auxiliary driver's suspend and resume callbacks.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c b/drivers/net/=
ethernet/broadcom/bnxt/bnxt_ulp.c
> index 735dafbd4a0c5..cefbca06264c1 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
> @@ -294,30 +294,35 @@ void bnxt_ulp_stop(struct bnxt *bp)
> =20
>  		aux_priv =3D bp->aux_priv[i];
>  		edev =3D bp->edev[i];
> -		mutex_lock(&edev->en_dev_lock);
>  		if (i =3D=3D BNXT_AUXDEV_FWCTL) {
> +			mutex_lock(&edev->en_dev_lock);
>  			edev->flags |=3D BNXT_EN_FLAG_ULP_STOPPED;
>  			mutex_unlock(&edev->en_dev_lock);
>  			continue;
>  		}
> +
> +		adev =3D &aux_priv->aux_dev;
> +		device_lock(&adev->dev);
> +		mutex_lock(&edev->en_dev_lock);

[Severity: High]
Can acquiring device_lock(&adev->dev) here and in bnxt_ulp_start() cause a
three-way deadlock with BNXT_STATE_IN_SP_TASK and netdev_lock(bp->dev)?

bnxt_sp_task() sets BNXT_STATE_IN_SP_TASK and leaves it set across
bnxt_ulp_restart(), bnxt_fw_reset(), and bnxt_fw_exception(), all of which
call bnxt_ulp_stop() or bnxt_ulp_start() before bnxt_lock_sp() clears that
bit.  Meanwhile, __bnxt_close_nic() holds netdev_lock(bp->dev) and waits in
while (bnxt_drv_busy(bp)) for BNXT_STATE_IN_SP_TASK to clear, while
bnxt_re_probe() and bnxt_re_remove() run under device_lock(&adev->dev) and
take netdev_lock(bp->dev) via bnxt_register_dev() / bnxt_unregister_dev().

CPU0                  CPU1                     CPU2
----                  ----                     ----
bnxt_close()
  netdev_lock(dev)
  __bnxt_close_nic()
                      bnxt_sp_task()
                        set BNXT_STATE_IN_SP_TASK
                        bnxt_fw_reset()
                          bnxt_ulp_stop()
                                               bnxt_re_probe()
                                                 [device_lock(&adev->dev)]
                                                 bnxt_register_dev()
                                                   netdev_lock(dev)
                                                   <-- blocks on CPU0
                            device_lock(&adev->dev)
                            <-- blocks on CPU2
  while (bnxt_drv_busy)
    <-- waits on CPU1

Because BNXT_STATE_IN_SP_TASK is an open-coded atomic-bit wait, lockdep does
not detect this cycle, leaving netdev_lock(bp->dev), rtnl_lock(),
bp->auxdev_lock, and device_lock(&adev->dev) permanently wedged.  Should
bnxt_sp_task() callers clear BNXT_STATE_IN_SP_TASK before calling into paths
that take device_lock(&adev->dev)?

[ ... ]

> @@ -337,33 +342,49 @@ void bnxt_ulp_start(struct bnxt *bp)

[ ... ]

> -		adev =3D &aux_priv->aux_dev;
> +		edev->en_state =3D bp->state;
> +		mutex_unlock(&edev->en_dev_lock);
> +
>  		if (adev->dev.driver) {
>  			const struct auxiliary_driver *adrv;
> =20
>  			adrv =3D to_auxiliary_drv(adev->dev.driver);
> -			edev->en_state =3D bp->state;
>  			adrv->resume(adev);
>  		}

[Severity: Medium]
Does releasing edev->en_dev_lock before adrv->resume(adev) expose a
use-after-free and double-free in bnxt_re when bnxt_re_dev_init() fails
during resume?

Previously, error paths in bnxt_re_dev_init() called bnxt_unregister_dev()
and self-deadlocked on edev->en_dev_lock before returning to
bnxt_re_add_device().  Now that bnxt_unregister_dev() can complete, a failed
bnxt_re_dev_init() leaves a dangling pointer in en_info->rdev:

drivers/infiniband/hw/bnxt_re/main.c:bnxt_re_add_device() {
	...
	bnxt_re_update_en_info_rdev(rdev, en_info, adev);

	rc =3D bnxt_re_dev_init(rdev, op_type);
	if (rc)
		goto re_dev_dealloc;
	...
re_dev_uninit:
	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
	bnxt_re_dev_uninit(rdev, BNXT_RE_COMPLETE_REMOVE);
re_dev_dealloc:
	ib_dealloc_device(&rdev->ibdev);
	...
}

bnxt_re_resume() ignores the error from bnxt_re_add_device(), reloads the
dangling en_info->rdev, and passes &rdev->ibdev to ibdev_info() without
rcu_read_lock().  Later, bnxt_re_remove() sees the stale non-NULL
en_info->rdev and invokes bnxt_re_remove_device(), triggering a
use-after-free and double ib_dealloc_device().  Clearing en_info->rdev on
the bnxt_re_dev_init() failure path and checking bnxt_re_add_device()'s
return value in bnxt_re_resume() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229203229.9613=
3-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
