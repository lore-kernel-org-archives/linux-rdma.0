Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137896;
	b=vxmfyl7+Xg7f7Qx2H4KpwXZILZyarOM7YILmJ+I7JFbMjG0MOBCgIwYPRBRD3aCtt8O/
	 DopC919FvEvDrtwcxbrqAg+DpGmX35tX4IO160LgIJZmwgqLSJtbXWb9AKvlIJLHHGDej
	 tXH0V4glhlSTPKmIdf6sQrb6hVqHxk7bNbpmGJXl2YRsVmnN7jsk4g5weQZI2fUMCEytK
	 2OzEcieJOsqjRhOhnBOofjEptfVYozKcEhamDaTFIyn7+/WFBGZ9VqlX/1uyJJigjkMY4
	 /WNRNAH4inwN08YYRAQQrcRokoBuhJk25wNgmKdDZ+tm6iSTAFUrR07GWlDWNE/MfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vZwSBYJktw2iNOWZUPDUvcHCqliIsTshJb3hDr3cMHs=;
	b=t2lmqr1xA35vG3WL4K/4g+bswzPUY5XZZf4GDzyhU6SUWwGKNzAmlEu8CL1ZlD+mkMKx
	 AfGEFREpyH3ZS/GtYLaeLZnqo+njDL5QE47btYkX6v/4uCsEwQ6NFV/oAGSg8LdWHStF9
	 xteG+o7JGkWhDuTaTtHiM8iH5UFzvF4IbO6vWYXDGyiO55Xy/iRCMIrsD/eDbehPgSxAP
	 M5IV1iE4nJmd+bDlb2LOG+HEMZ8lkuCpxNdUpAMEIc/QjvINfzUAAC3W2zp9lzSjiG/8y
	 OWshOiSHGSN0PtB6kSzTDUOuJ5Fi/6bi8scpPwzE2Htem6JejWXrDQcSrQ7q4De8ICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0AA0o6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095DB606A320
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 15:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0AA0o6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62FA51F00929;
	Tue,  1 Dec 2026 15:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137895;
	bh=vZwSBYJktw2iNOWZUPDUvcHCqliIsTshJb3hDr3cMHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0AA0o6rdxUb5wHzMk859YPV9Gutv9G1L+UGYCFC9mMT8tOk5L2o6OmavQlCk9wuW
	 coHBdsJGjbCMMHFvwcDhORssrmnv69BwyvxaInY8m2d09L2UJ8SSlEZONNA6zBVbiO
	 FIKUqxOn/tBcPr6nLG1tFkzJH0T6V0OLqo1q+QYmpYAY1B4ayeofh+smYpHOQJneex
	 WWKjSL87dXWuHDGQj0LJtvqv7G3zNMrHi6qWHhwDmdY/wuRFZKvY69td7ZYomuVMsK
	 UHLmhWwvY5VFs7jG7qkuTLfeIFdciVXlPgDUb6gtfpK8h59sYj40xUaDQ6k5jmsjM6
	 4Ic4oNXx43BEA==
Message-ID: <sashiko-outbox-243557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5.10] RDMA/hfi1: shut down the trap timer before
 unregistering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Martyniuk" <alexevgmart@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261201150054.510414-1-alexevgmart@gmail.com>
References: <20261201150054.510414-1-alexevgmart@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:11:34 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/hfi1: del_timer_sync() in hfi1_unregister_ib_device()
  allows timer rearm
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [Critical] IB/hfi1: use-after-free in hfi1_register_ib_device() [1]
--

commit 9089d1fc596021ec5bdbfe05b339211369afcf37
Author: Hongyan Xu <getshell@seu.edu.cn>

RDMA/hfi1: shut down the trap timer before unregistering

This backport stops each port's rvp.trap_timer with del_timer_sync() at
the start of hfi1_unregister_ib_device().

Link: https://patch.msgid.link/20260928134151.1213-1-getshell@seu.edu.cn

> diff --git a/drivers/infiniband/hw/hfi1/verbs.c b/drivers/infiniband/hw/h=
fi1/verbs.c
> index 693922df3543b..40695c001ed96 100644
> --- a/drivers/infiniband/hw/hfi1/verbs.c
> +++ b/drivers/infiniband/hw/hfi1/verbs.c
> @@ -1950,6 +1950,10 @@ int hfi1_register_ib_device(struct hfi1_devdata *d=
d)
>  void hfi1_unregister_ib_device(struct hfi1_devdata *dd)
>  {
>  	struct hfi1_ibdev *dev =3D &dd->verbs_dev;
> +	int i;
> +
> +	for (i =3D 0; i < dd->num_pports; i++)
> +		del_timer_sync(&dd->pport[i].ibport_data.rvp.trap_timer);
> =20
>  	hfi1_verbs_unregister_sysfs(dd);

[Severity: High]
Can rvp.trap_timer still be re-armed after del_timer_sync() runs at the
start of hfi1_unregister_ib_device()?

In the upstream commit, timer_shutdown_sync() clears timer->function so
later mod_timer() calls become no-ops.  Replacing it with del_timer_sync()
at the same point in the function leaves rvp.send_agent and the port link
active while hfi1_verbs_unregister_sysfs() and rvt_unregister_device() run
(rvp.send_agent is only cleared inside rvt_unregister_device() ->
rvt_free_mad_agents(), and shutdown_device() disables link and receive
interrupts after hfi1_unregister_ib_device() returns):

CPU0                                  CPU1
remove_one()
  hfi1_unregister_ib_device()
    del_timer_sync(&...trap_timer)
                                      hfi1_bad_pkey()
                                        send_trap()
                                          check_and_add_trap()
                                            mod_timer(&...trap_timer, ...)
    hfi1_verbs_unregister_sysfs()
    rvt_unregister_device()
  ...
  postinit_cleanup()
    hfi1_free_devdata(dd)
                                      <softirq>
                                        hfi1_handle_trap_timer()
                                          spin_lock_irqsave(&ibp->rvp.lock)
                                            <-- use-after-free

In addition, the commit message still states that the shutdown form
prevents a concurrent path from re-arming the timer.

[Severity: Critical]
This problem wasn't introduced by this patch, but can the error unwind
path in hfi1_register_ib_device() leave rvp.trap_timer and dev->mem_timer
armed [1] after failure?

hfi1_register_ib_device() sets up each port's rvp.trap_timer via
init_ibport() and initializes dev->mem_timer before calling
rvt_register_device() and hfi1_verbs_register_sysfs():

drivers/infiniband/hw/hfi1/verbs.c:hfi1_register_ib_device() {
    ...
	ret =3D rvt_register_device(&dd->verbs_dev.rdi);
	if (ret)
		goto err_verbs_txreq;

	ret =3D hfi1_verbs_register_sysfs(dd);
	if (ret)
		goto err_class;

	return ret;

err_class:
	rvt_unregister_device(&dd->verbs_dev.rdi);
err_verbs_txreq:
	verbs_txreq_exit(dev);
	dd_dev_err(dd, "cannot register verbs: %d!\n", -ret);
	return ret;
}

If hfi1_verbs_register_sysfs() fails after the device has been exposed by
rvt_register_device(), neither trap_timer nor dev->mem_timer is cancelled
before the caller unwinds and frees hfi1_devdata, leading to a
use-after-free when either timer expires.

[1] https://sashiko.dev/#/bug/linux-a172e3e9-8e63-4881-a07f-6c919cc2c0fa

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201150054.5104=
14-1-alexevgmart@gmail.com?part=3D1
