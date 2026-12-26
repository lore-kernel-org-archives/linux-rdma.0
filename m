Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294928;
	b=hMqPhiHAaMNlKb7pkJHSziKFBJc/yizjNnv27diBKsZ21uk79E20U/dTyo4CO+NV+/25
	 bDy9GmVeIIc8PnorKaemz48eF9X52aMdCHVKuacrxeshps+hHjG17+NtDWH5mMGukJqxl
	 OB22tYiu7YxOm5EohdsW++Qb6pOZtVh7tVbIHJmxRWTqDCycnr5hN1REQjlfTCt+JMdEY
	 Wkw72UeWwNeCzrt/YjvVoGYUIRQGM6DP4ob/4Ok0B+maei8lPu14friHBN3SwMVTF8tzt
	 FmXILCAk2aJPDpO7TUeERhcAzE5EojAJiAFcjq5mFYGGBBmZnxJr8lFOz7T+AG1qV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AfvKIEvxD9lIjefzY30Vct6t3ztuzDRMb29lGbOfhKg=;
	b=F4erJ7SeKDqxc1mNSJEt9RLbpswBaIFMmlrdrEOoKcb5SvMrS3q+0HMAsWAvAQIpKzJ7
	 EtYAcCzDcn4XBTsBrxvnLgKn2rIsHY46gjVlnhZo1qnYzx2awu+b4mMlNFsclrtLhBr4e
	 okf/00LnQgwGm4/nsGpY3GZs9BjqmcTE1NJIadZxTzuAMaug/BUhpjWTTLI23gG//a0Dg
	 V013DvBYOGYGULk4vAiXeBVGILt7zxMuippC414ScvnVQ44i2HTbO85OrOhMK+ZFm4LZp
	 NXen1yAM9X06fdYMa0WUCRc62bOAHswD17UucVm1Dv6JvjVkXSTVYVCjOBouJJhE4nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8k7BUsy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CCD606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 14:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8k7BUsy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A64B1F000D9;
	Sat, 26 Dec 2026 14:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294928;
	bh=AfvKIEvxD9lIjefzY30Vct6t3ztuzDRMb29lGbOfhKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A8k7BUsyRxjYIJMs523Yy2Z9qqRLXyuO4Wohn9OzZ2d28XQ8JJVBQ71tMd9fjJOgD
	 0VE7umDOCvXRnObS/9LHi5ygQxly+lYtqqMnM05xrZXQUBaxnCjz2w/U7qsEFWGgVi
	 l3yNUx0l6g3r5irN354VZvdjqgFKIED9O7m1QyIoKOEDPl0kqUfj7nGjigzwnW8Gpp
	 +C+yTJZk1BdfxyTbfoyo6fnm0oU+lOHP7u+iV3VDIeb04daY21IlRqMwVhibEd6A/Z
	 J+k/oldaNWZJDJjsTxq6V5gKkWj6E0uOReqvgMMFLFyXefPsYkzBSURdjzT+puMjWH
	 V3vpkL+NOq2cA==
Message-ID: <sashiko-outbox-289029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] nvme-rdma: device removal hangs while a queue is
 connecting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kritharth Shetty" <kritharth26@gmail.com>, linux-nvme@lists.infradead.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261226140756.1128919-1-kritharth26@gmail.com>
References: <20261226140756.1128919-1-kritharth26@gmail.com>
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
Date: Sat, 26 Dec 2026 14:22:08 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-rdma: missing Signed-off-by trailer in commit message
- [High] nvme-rdma: iWARP deadlock destroying QP under handler_mutex
  before cm_id
- [Medium] nvme-rdma: DEVICE_REMOVAL overwrite races cm_error and causes
  shared-CQ UAF
- [Medium] nvme-rdma: holding handler_mutex across IB teardown stalls CM
  workqueues
- [Low] nvme-rdma: missing Fixes trailers on bug-fix commit
--

commit a1db600bfd3265c018ba90165073acfb69dd9c09
Author: Kritharth Shetty <kritharth26@gmail.com>

> nvme-rdma: device removal hangs while a queue is connecting
>
> Hi,
>
> If an RDMA device is removed while an nvme-rdma queue is still
> connecting, the removal never finishes. I can reproduce this on 7.4-rc6,
> and the code involved is the same in 7.4.
>
> Cause
> -----
> nvme_rdma_alloc_queue() sleeps in nvme_rdma_wait_for_cm() until cm_done
> is completed. On removal, cma_send_device_removal_put() moves the id to
> RDMA_CM_DEVICE_REMOVAL, after which the CMA drops later events for it,
> and delivers RDMA_CM_EVENT_DEVICE_REMOVAL as the last one.
> nvme_rdma_cm_handler() ignores that event, so nothing completes cm_done.
> The sleeper still holds the cm_id, and cma_process_remove() waits for it:
>
>   Workqueue: ib-unreg-wq ib_unregister_work [ib_core]
>    wait_for_completion+0x148/0x280
>    cma_process_remove+0x3fb/0x4a0 [rdma_cm]
>    cma_remove_one+0xb1/0x1c0 [rdma_cm]
>    remove_client_context+0xaa/0x100 [ib_core]
>    disable_device+0xf0/0x1f0 [ib_core]
>    __ib_unregister_device+0x1b1/0x250 [ib_core]
>
>   Workqueue: nvme-wq nvme_rdma_reconnect_ctrl_work [nvme_rdma]
>    wait_for_completion_interruptible+0x24/0x40
>    nvme_rdma_alloc_queue+0x1b5/0x290 [nvme_rdma]
>    nvme_rdma_configure_admin_queue+0x43/0x410 [nvme_rdma]
>    nvme_rdma_reconnect_ctrl_work+0x46/0x70 [nvme_rdma]
>
> (The traces are shortened to the main calls.)
>
> A user can interrupt "nvme connect", but not the reconnect worker. The
> event was already ignored before 0525af711b66 ("nvme-rdma: remove timeout
> for getting RDMA-CM established event"), but the wait then timed out
> after 3 seconds.
>
> How to reproduce
> ----------------
> nvme-rdma over rdma_rxe on an emulated igb NIC in QEMU:
>
>   1. connect a controller, then pause the target VM so that connect
>      requests go unanswered (its address pinned with "arp -s");
>   2. wait for a reconnect attempt to start;
>   3. echo 1 > /sys/bus/pci/devices/<nic>/remove
>
> A new connect in step 2 behaves the same. On my laptop, under KVM, the
> removal was still blocked after 131 s in 4 of 4 runs (two new connects,
> two reconnects), which is when the script stops watching. Without a
> removal, the same connect gives up after about 82 s. On a second machine,
> without KVM, it was blocked after 131 s in 5 of 5 runs, and after 400 s
> in 2 of 2 longer runs where the target was resumed 40 s after the
> removal.
>
> This all uses software RDMA on an emulated NIC. I have not tested RDMA
> hardware.
>
> Relation to other patches
> -------------------------
> "nvme-rdma: fix ib_device removal race that hangs PCI unbind" v3 [1] ends
> in the same cma_process_remove() wait, but fixes a controller published
> after nvme_rdma_remove_one() walked the list. With v3 applied, a new
> connect plus PCI removal still hung (1 run, without KVM).
>
> The reconnect case also hits the use-after-free that "nvme-rdma: hold
> nvme_rdma_device reference in remove_one" [2] fixes.
>
> Possible fix
> ------------
> Only completing cm_done on RDMA_CM_EVENT_DEVICE_REMOVAL is not enough.
> The error path calls rdma_destroy_id() before it destroys the QP and CQ,
> and that lets cma_remove_one() finish. With a 5 s sleep added between the
> two, device teardown overtook the cleanup and KASAN reported
> use-after-free (2 of 2 runs).
>
> The diff below also destroys the QP and CQ before the cm_id, under
> rdma_lock_handler(), and ignores CM events from then on. With it, removal
> finished without warnings in four different tests, one run each, without
> KVM. Two of them had the same 5 s sleep and [2] applied. It has not been
> tested with I/O under load, target restarts or RDMA hardware.
>
> It changes the teardown order for every queue, and the comment it removes
> says the current order was chosen to avoid late CM events. So I would
> like your view first: is this the right direction, or should
> nvme_rdma_remove_one() stop and wait for connects in progress instead?
>
> I would like to work on the fix myself, and can send a proper patch for
> whichever approach you prefer.
>
> The bug was found and this report and the diff were written with the help
> of an AI assistant (Claude), which also ran the tests.
>
> [1] https://lore.kernel.org/r/20260831221355.1715088-1-cachen@purestorage=
.com
> [2] https://lore.kernel.org/r/20260704162757.1792325-1-zzzccc427@gmail.com
>
> Thanks,
> Kritharth Shetty

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
patch submission under Documentation/process/submitting-patches.rst.

[Severity: Low]
This fixes the device-removal hang and the cm_id/QP teardown order.
Should a proper patch include these Fixes trailers?

  Fixes: 0525af711b66 ("nvme-rdma: remove timeout for getting RDMA-CM estab=
lished event")
  Fixes: eb1bd249ba01 ("nvme-rdma: fix memory leak during queue allocation")
  Fixes: 9817d763dbe1 ("nvme-rdma: destroy cm id before destroy qp to avoid=
 use after free")

> diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> index c45e45dec2878..26aad709f20e7 100644
> --- a/drivers/nvme/host/rdma.c
> +++ b/drivers/nvme/host/rdma.c

[ ... ]

> @@ -443,12 +444,7 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_r=
dma_queue *queue)
>  		ib_mr_pool_destroy(queue->qp, &queue->qp->sig_mrs);
>  	ib_mr_pool_destroy(queue->qp, &queue->qp->rdma_mrs);
> =20
> -	/*
> -	 * The cm_id object might have been destroyed during RDMA connection
> -	 * establishment error flow to avoid getting other cma events, thus
> -	 * the destruction of the QP shouldn't use rdma_cm API.
> -	 */
> -	ib_destroy_qp(queue->qp);
> +	rdma_destroy_qp(queue->cm_id);
>  	nvme_rdma_free_cq(queue);
> =20
>  	nvme_rdma_free_ring(ibdev, queue->rsp_ring, queue->queue_size,
> @@ -457,6 +453,20 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_r=
dma_queue *queue)
>  	nvme_rdma_dev_put(dev);
>  }
> =20
> +/*
> + * The cm_id keeps the RDMA device from being torn down, so it must go l=
ast.
> + * Close it to further CM events first, as they may use the QP.
> + */
> +static void nvme_rdma_destroy_queue_cm(struct nvme_rdma_queue *queue)
> +{
> +	rdma_lock_handler(queue->cm_id);
> +	set_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags);
> +	nvme_rdma_destroy_queue_ib(queue);
> +	rdma_unlock_handler(queue->cm_id);
> +
> +	rdma_destroy_id(queue->cm_id);
> +}

[Severity: High]
Can destroying the QP under rdma_lock_handler() before rdma_destroy_id()
deadlock on iWARP transports?

During active iWARP connect, iw_cm_connect() takes a provider QP reference
via iw_add_ref(qp), and every in-tree iWARP provider (siw, qedr, erdma,
irdma, cxgb4) blocks inside destroy_qp until all QP references drop to
zero.  On siw, aborting nvme_rdma_alloc_queue() while connecting (for
example via RDMA_CM_EVENT_DEVICE_REMOVAL or a signal) leaves
siw_qp_cm_drop() emitting no IW_CM upcall in SIW_EPSTATE_CONNECTING, so
iw_cm holds its QP reference until destroy_cm_id() runs inside
rdma_destroy_id().  Calling rdma_destroy_qp() first therefore blocks
forever in siw_destroy_qp().

Holding id_priv->handler_mutex across rdma_destroy_qp() also creates an
ABBA deadlock with the single-threaded ordered iwcm_wq across all iWARP
providers:

CPU0                              CPU1 (iwcm_wq)
----                              --------------
nvme_rdma_destroy_queue_cm()      cm_conn_rep_handler()
  rdma_lock_handler()
  (holds handler_mutex)
  nvme_rdma_destroy_queue_ib()      cma_iw_handler()
    rdma_destroy_qp()                 mutex_lock(&id_priv->handler_mutex)
      ib_destroy_qp()                 <-- blocks on handler_mutex
        wait_for_completion()
        <-- waits for cm_close_handler() on iwcm_wq

 *** DEADLOCK ***

Because iwcm_wq is single-threaded and ordered, any queued
cm_close_handler() needed to call iw_rem_ref(qp) can never run, wedging
queue teardown, RDMA device unregistration, and all iWARP CM processing
host-wide.

[Severity: Medium]
Does holding id_priv->handler_mutex across all of
nvme_rdma_destroy_queue_ib() stall the shared RDMA CM workqueues?

nvme_rdma_destroy_queue_ib() runs synchronous hardware teardown for each
queue (up to 2 * queue_size ib_dereg_mr() calls, QP and CQ teardown, ring
DMA unmaps, and PD deallocation on the last reference).  During
nvme_rdma_teardown_io_queues(), nvme_rdma_stop_io_queues() first triggers
disconnect CM events on every I/O queue, and nvme_rdma_free_io_queues()
then loops over all queues calling nvme_rdma_destroy_queue_cm().

Because cma_wq and iwcm_wq are host-wide single-threaded ordered
workqueues and cm.wq has max_active=3D1 per CPU, any CM handler blocking on
id_priv->handler_mutex stalls CM event processing for unrelated NVMe
controllers and other RDMA ULPs for the full teardown duration.  Since
setting NVME_RDMA_Q_CM_CLOSING already makes nvme_rdma_cm_handler() return
immediately, rdma_unlock_handler() can be called before
nvme_rdma_destroy_queue_ib().

[ ... ]

> @@ -1952,7 +1964,11 @@ static int nvme_rdma_cm_handler(struct rdma_cm_id =
*cm_id,
>  		nvme_rdma_error_recovery(queue->ctrl);
>  		break;
>  	case RDMA_CM_EVENT_DEVICE_REMOVAL:
> -		/* device removal is handled via the ib_client API */
> +		/*
> +		 * Teardown is handled via the ib_client API, but no further
> +		 * CM event will arrive: wake a queue still connecting.
> +		 */
> +		cm_error =3D -ENODEV;
>  		break;
>  	default:
>  		dev_err(queue->ctrl->ctrl.device,

[Severity: Medium]
Can setting cm_error =3D -ENODEV unconditionally on
RDMA_CM_EVENT_DEVICE_REMOVAL race with nvme_rdma_wait_for_cm() and cause a
use-after-free on a shared CQ?

CPU0                              CPU1
nvme_rdma_alloc_queue()           nvme_rdma_cm_handler(ESTABLISHED)
  nvme_rdma_wait_for_cm()           nvme_rdma_conn_established()
    wait_for_completion...()          post rsp_ring WRs to shared CQ
                                    queue->cm_error =3D 0
                                    complete(&queue->cm_done)
                                  nvme_rdma_cm_handler(DEVICE_REMOVAL)
    read queue->cm_error            queue->cm_error =3D -ENODEV  <-- data r=
ace
    (sees -ENODEV)
  out_destroy_cm_id:
    nvme_rdma_destroy_queue_cm()
      rdma_destroy_qp()  (flushes WRs to shared CQ)
      ib_cq_pool_put()   (does not drain softirq)
      nvme_rdma_free_ring()  (frees rsp_ring)
                                  <softirq> ib_poll_handler()
                                    __ib_process_cq()
                                      wc->wr_cqe->done()  <-- use-after-free

nvme_rdma_wait_for_cm() reads queue->cm_error twice without holding
handler_mutex or using READ_ONCE(), which is a data race against the
DEVICE_REMOVAL write.  If it observes -ENODEV after ESTABLISHED already
posted rsp_ring receives to a shared IB_POLL_SOFTIRQ CQ,
nvme_rdma_alloc_queue() tears down the queue without calling
rdma_disconnect() or ib_drain_qp().

On software providers such as rdma_rxe and siw, ib_destroy_qp() flushes
the posted receive WRs into the shared CQ and frees the QP, while
ib_cq_pool_put() only decrements cq->cqe_used without draining softirq
polling.  When ib_poll_handler() later processes those CQEs, it invokes
wc->wr_cqe->done() through freed rsp_ring memory and dereferences freed
queue and QP state.  Avoiding the cm_error overwrite once ESTABLISHED has
completed, or draining the QP before freeing the CQ and rsp_ring, would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226140756.1128=
919-1-kritharth26@gmail.com?part=3D1
