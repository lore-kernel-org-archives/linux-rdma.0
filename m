Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554089;
	b=fT8WssD++KrpNkHtG+FY8/QsPQadBnvlHYh1Mzuc0ifDDFZhDTz7b+L2XTrRitiLZm4D
	 D/WxC6f8c3DrgmtsSdvBsO7d6TsE1vCSJRCPEK4+aImD+qtW1oTWVPGoy3y3BbJPrwNvX
	 qny1d8/nPDptihc3HV6HJjYPpyL4XApNKhylTprEDX4H8C29EOfKYYXhmQmSEiD6N+bpl
	 HYsqlBzkb2c19J8YaX7X5vV7pynboKeLZF8vKFNUaIrdi8HqdPh+KCbclRa14iQ5y+AeF
	 m5oHO9MUDv8j+HmWZCJpSFX/qhpcemIYvbRquB2mATSd+8+DXBJ8dY8dlA/u9tibU/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554089;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:X-Original-From:Subject:
	 Date:References:To:User-Agent:X-Lms-Return-Path:
	 Content-Transfer-Encoding:In-Reply-To:Content-Type:Cc:Mime-Version:
	 Received;
	bh=UQ/KBxtIWV0i9PY/gK5QIcu5OfrqnmJIEgleDJfErf8=;
	b=Nerjf+c40ZD590cjKA0nlqVqIFJAIhCjagNZs3wwpCdjU87gY3xciDi6sLLzC0+LN51u
	 T97DKX8j59UdCXcTBud266F07ABj7Ng88N9OM/jbt/IDqBwauM/81N17oCZ38cTzcD9JW
	 V6iZo5QDyFOioEO2mkbP/OpsEEi4Pw/1TlB763s9265nbfxWNmViRVp6f+3lb58dR1ZoD
	 YSR0k2HeNtc2vQYX4tXaLMPVRg29wFgUopwim3SpTWASdFxSHBI1Ca6dplFr2rRNM1say
	 kllgh+uHm4hR4bl+mQYWi08+hi3FYt4xcPPISusAicGf/4J+xul6SMJnKJkWtt4wm9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="bA1+bo5/";
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738C4606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 10:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=bA1+bo5/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796554082; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=UQ/KBxtIWV0i9PY/gK5QIcu5OfrqnmJIEgleDJfErf8=;
 b=bA1+bo5/HnhN1HJQH+FdnmWWFNqWArq5GBVnDCCHz57H2/yplK5dCoVcxoPt0LYUffGJ0s
 cOEWi5gVqe4lEXQBw8QI+EWyaB/KtIwHbCMNFtwUJAA3t9TVQMqjF6FHXv17d3q6NEPMtm
 fP5UIXEOu9S8tAM/qC5gggFT8MCJyKYoHAbdduvSZNlvK2bxXwUQVtKstHsfrdhDQhDKDd
 YSxfaUoPEhTMe/cqGKCu+ERRhdo4zi5qQsFD8GaIQi9b1w7VegJR97omVFC3l9CtahOxBy
 T5pDGuS/8zxfwXz+n6KOZUkEr8g/f6U6L8omo+hGgwuAxxu5o5qr2+YYF/5PNg==
From: "Xin Tian" <tianx@yunsilicon.com>
Message-Id: <0f6956e6-f6b8-420d-9436-abf5364cc639@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Subject: Re: [PATCH v2 08/11] net/xsc: add the single TX/RX channel
Date: Sun, 6 Dec 2026 18:47:53 +0800
References: <20261126145733.70868-9-tianx@yunsilicon.com> <179579508072.3135.14994924132240509860@kernel.org>
To: <netdev-bot+sashiko@kernel.org>
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b153d60+74a86a+vger.kernel.org+tianx@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179579508072.3135.14994924132240509860@kernel.org>
Content-Type: text/plain; charset=UTF-8
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <jgg@ziepe.ca>, 
	<leon@kernel.org>, <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, 
	<linux-rdma@vger.kernel.org>, <kerneljasonxing@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [127.0.0.1] ([183.193.56.225]) by smtp.feishu.cn with ESMTPS; Sun, 06 Dec 2026 18:47:59 +0800

On 11/27/2026 11:58 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 11 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 4 =C2=B7 Low: 6
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] xsc_eth_alloc_rq()
>    (drivers/net/ethernet/yunsilicon/xsc/net/main.c) reports success when=
=E2=80=A6
> - [Medium] The teardown order in xsc_eth_close() is not the reverse of
>    xsc_eth_open().
> - [Medium] xsc_eth_build_queue_param() sets the RQ depth to `rq_size =3D
>    BIT(xdev->caps.log_max_qp_depth)` (line 38) with no clamp.
> - [Medium] ENABLE_NIC_HCA in xsc_eth_enable_nic_hca() writes the absolute
>    QPN returned by CREATE_QP into in.rss.rqn_base (line 745).
> - [Medium] net/xsc: WQ DMA buffers freed on xsc_core_eth_destroy_qp()
>    rollback failure
> - [Low] Software and the CREATE_QP mailbox round the WQE stride
>    differently.
> - [Low] When DESTROY_QP fails, xsc_eth_close_qp_rq() and
>    xsc_eth_close_qp_sq() return early on purpose and leak the WQ buffer,=
=E2=80=A6
> - [Low] The patch adds EXPORT_SYMBOL_GPL(xsc_fill_page_array) in
>    drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c (line 124), and the=E2=
=80=A6
> - [Low] In xsc_eth_qp_event(), the branch for an unknown queue type
>    prints `type` (the async event code) instead of qp->eth_queue_type,=E2=
=80=A6
> - [Low] xsc_dma_zalloc_coherent_node() (pci/alloc.c, lines 155-158) saves
>    the numa_node of the shared, live PCI device, overwrites it with=E2=80=
=A6
> - [Low] xsc_eth_open_channel() reads the live IRQ descriptor's affinity
>    mask without desc->lock: `aff =3D irq_get_affinity_mask(irqn); if (aff=
)=E2=80=A6
>
> --
>
> net/xsc: add the single TX/RX channel
>
> This patch brings up a single TX/RX channel on the xsc netdev. It builds
> the queue parameters, creates the CQs, SQ and RQ through the core, and
> enables the NIC HCA from ndo_open. It also adds the work queue ring helpe=
rs
> and the fragmented DMA buffer allocation helpers in the pci core.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/net/main.c
>> index b9e75d7e14e78..1c7bbc27d8c4f 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> @@ -25,6 +25,774 @@ static void xsc_eth_netdev_init(struct xsc_adapter *=
adapter)
>>   	netif_carrier_off(adapter->netdev);
>>   }
>>  =20
>> +static void xsc_eth_build_queue_param(struct xsc_adapter *adapter,
>> +				      struct xsc_queue_attr *attr, u8 type)
>> +{
>> +	struct xsc_core_device *xdev =3D adapter->xdev;
>> +
>> +	if (adapter->nic_param.sq_size =3D=3D 0)
>> +		adapter->nic_param.sq_size =3D min_t(u32,
>> +						   BIT(xdev->caps.log_max_qp_depth),
>> +						   XSC_SQCQ_ELE_NUM);
>> +	if (adapter->nic_param.rq_size =3D=3D 0)
>> +		adapter->nic_param.rq_size =3D BIT(xdev->caps.log_max_qp_depth);
> [Severity: Medium]
> Should rq_size be clamped here the same way sq_size is?
>
> Further down, the RQ's CQ gets min(XSC_RQCQ_ELE_NUM, caps.max_cqes)
> entries. If firmware reports log_max_qp_depth above 11, the RQ ring ends =
up
> deeper than its 2048-entry CQ. Once the receive path fills the ring, coul=
d
> more completions be outstanding than the CQ can hold?
>
> The sq_size clamp only uses XSC_SQCQ_ELE_NUM and ignores caps.max_cqes, s=
o
> the SQ can also end up deeper than its CQ.
>
> Separately, struct xsc_wq_cyc in xsc_eth_wq.h stores the ring size in u16
> fields:
>
> struct xsc_wq_cyc {
> 	struct xsc_frag_buf_ctrl fbc;
> 	u16			sz;
> 	u16			wqe_ctr;
> 	u16			cur_sz;
> };
>
> xsc_wq_cyc_get_size() returns u32, though. With log_max_qp_depth >=3D 16,
> xsc_eth_wq_cyc_create() would truncate wq->sz to 0. xsc_wq_cyc_missing()
> would then never be positive, so the RX ring would never be posted. Can
> firmware report a value in that range?

Fixed. Every ring is now clamped to min(BIT(log_max_qp_depth),
min(<CQelenum>, max_cqes)) so it never runs deeper than its CQ, and the
RQ depth also fits the 13-bit RX doorbell PID.
> [ ... ]
>
>> +	} else if (type =3D=3D XSC_QUEUE_TYPE_RQ) {
>> +		attr->ele_num =3D adapter->nic_param.rq_size;
>> +		attr->ele_size =3D xdev->caps.recv_ds_num * XSC_RECV_WQE_DS;
>> +		attr->ele_log_size =3D order_base_2(attr->ele_size);
>> +		attr->q_log_size =3D order_base_2(attr->ele_num);
>> +	} else if (type =3D=3D XSC_QUEUE_TYPE_SQ) {
>> +		attr->ele_num =3D adapter->nic_param.sq_size;
>> +		attr->ele_size =3D xdev->caps.send_ds_num * XSC_SEND_WQE_DS;
>> +		attr->ele_log_size =3D order_base_2(attr->ele_size);
>> +		attr->q_log_size =3D order_base_2(attr->ele_num);
>> +	}
>> +}
> [Severity: Low]
> The software WQE stride here is order_base_2(ds_num * 16), which rounds
> up. xsc_eth_open_qp_sq() and xsc_eth_open_qp_rq() pass the hardware a siz=
e
> that rounds down:
>
> 	in->req.log_sq_sz =3D ilog2(xdev->caps.send_ds_num) + q_log_size;
> 	in->req.log_rq_sz =3D ilog2(xdev->caps.recv_ds_num) + q_log_size;
>
> send_ds_num and recv_ds_num come from firmware, and nothing checks that
> they are powers of two. If one is not, do the hardware and software then
> disagree on WQE offsets and ring size?
>
> Could one rounding be used consistently, or non-power-of-two values be
> rejected?

Declined. SEG_NUM is in {1,4} on this firmware, so the stride is always a
power of two and ilog2() and order_base_2() give the same answer.
> [ ... ]
>
>> +static void xsc_eth_qp_event(struct xsc_core_qp *qp, int type)
>> +{
>> +	struct xsc_core_device *xdev;
>> +	struct xsc_rq *rq;
>> +	struct xsc_sq *sq;
>> +
>> +	if (qp->eth_queue_type =3D=3D XSC_RES_RQ) {
>> +		rq =3D container_of(qp, struct xsc_rq, cqp);
>> +		xdev =3D rq->cq.xdev;
>> +	} else if (qp->eth_queue_type =3D=3D XSC_RES_SQ) {
>> +		sq =3D container_of(qp, struct xsc_sq, cqp);
>> +		xdev =3D sq->cq.xdev;
>> +	} else {
>> +		pr_err("%s:Unknown eth qp type %d\n", __func__, type);
> [Severity: Low]
> This isn't a bug, but should this print qp->eth_queue_type instead of typ=
e?
> type is the async event code, not the queue type that failed the check.

Fixed, prints eth_queue_type now.
> [ ... ]
>
>> +static int xsc_eth_open_channel(struct xsc_adapter *adapter,
>> +				struct xsc_channel *c,
>> +				struct xsc_channel_param *chl_param)
>> +{
> [ ... ]
>
>> +	ret =3D xsc_core_vector2eqn(xdev, 0, &eqn, &irqn);
>> +	if (ret)
>> +		goto err_out;
>> +	aff =3D irq_get_affinity_mask(irqn);
>> +	if (aff)
>> +		c->cpu =3D cpumask_first(aff);
> [Severity: Low]
> Can c->cpu end up >=3D nr_cpu_ids here?
>
> The affinity mask is read without desc->lock. On a system with more than
> BITS_PER_LONG CPUs, a concurrent write to /proc/irq/N/smp_affinity could
> briefly expose an empty mask. xsc_eth_alloc_cq(), xsc_eth_open_qp_sq() an=
d
> xsc_eth_alloc_rq() then use c->cpu in cpu_to_node(c->cpu) without a range
> check.
>
> Would cpumask_first_and() with cpu_online_mask, plus a fallback when the
> result is >=3D nr_cpu_ids, be safer?

Fixed: uses cpumask_first_and(aff, cpu_online_mask) and falls back to 0
when the result is >=3D nr_cpu_ids.
> [ ... ]
>
>> +static int xsc_eth_alloc_rq(struct xsc_channel *c,
>> +			    struct xsc_rq *prq,
>> +			    struct xsc_rq_param *prq_param)
>> +{
> [ ... ]
>
>> +	ret =3D xsc_eth_wq_cyc_create(c->adapter->xdev, &prq_param->wq,
>> +				    q_log_size, ele_log_size, &prq->wqe.wq,
>> +				    &prq->wq_ctrl);
>> +	if (ret)
>> +		return ret;
>> +
>> +	wq_sz =3D xsc_wq_cyc_get_size(&prq->wqe.wq);
>> +	prq->wqe.di =3D kvzalloc_node(array_size(wq_sz, sizeof(*prq->wqe.di)),
>> +				    GFP_KERNEL, cpu_to_node(c->cpu));
>> +	if (!prq->wqe.di)
>> +		goto err_destroy_wq;
> [Severity: High]
> Is ret still 0 at this point? The last assignment was the successful
> xsc_eth_wq_cyc_create(). If kvzalloc_node() fails, this path frees the WQ
> buffer and returns 0.
>
> xsc_eth_open_qp_rq() then treats the call as a success:
>
> xsc_eth_open_qp_rq()
>      hw_npages =3D DIV_ROUND_UP(prq->wq_ctrl.buf.size, XSC_PAGE_SIZE_4K);
>      ...
>      xsc_core_fill_page_frag_array(&prq->wq_ctrl.buf,
>                                    &in->req.pas[0], hw_npages);
>      ret =3D xsc_core_eth_create_qp(xdev, in, inlen, &prq->rqn);
>
> xsc_core_frag_buf_free() kfree()s buf->frags but leaves frags, npages and
> size unchanged. xsc_core_fill_page_frag_array() therefore reads the freed
> frags array. CREATE_QP is then given the DMA addresses of pages that
> dma_free_coherent() has already released. Could the device then DMA into
> freed memory?
>
> Later, xsc_eth_free_qp_rq() runs, from either the CREATE_QP failure path =
or
> xsc_eth_close_qp_rq(). It calls xsc_eth_wq_destroy() again on the same
> stale buf, so every coherent frag and buf->frags would be freed a second
> time.
>
> With the receive patch that follows, xsc_eth_modify_qps_channel() also en=
ds
> up posting RX WQEs while di =3D=3D NULL, page_pool =3D=3D NULL and wqe_bu=
lk =3D=3D 0.
>
> Should ret be set to -ENOMEM before the goto, and should
> xsc_core_frag_buf_free() clear buf->frags and buf->npages?

Good catch, ret =3D -ENOMEM before the goto now.
> [ ... ]
>
>> +static void xsc_eth_close_channel(struct xsc_channel *c, bool free_rq)
>> +{
>> +	if (free_rq)
>> +		xsc_eth_close_qp_rq(c, &c->qp.rq);
>> +	xsc_eth_close_cq(c, &c->qp.rq.cq);
>> +	memset(&c->qp.rq, 0, sizeof(struct xsc_rq));
>> +
>> +	xsc_eth_close_qp_sq(c, &c->qp.sq);
>> +	xsc_eth_close_cq(c, &c->qp.sq.cq);
>> +	memset(&c->qp.sq, 0, sizeof(struct xsc_sq));
>> +}
> [Severity: Low]
> When DESTROY_QP fails, xsc_eth_close_qp_rq() and xsc_eth_close_qp_sq()
> return early on purpose and leak the WQ buffer, because the QP is still
> live in firmware. They return void, though.
>
> Does this function then destroy the CQ that the live QP is still bound to=
,
> and memset() away its QPN and wq_ctrl?
>
> If so, there is no way to retry the destroy or reclaim the leaked DMA
> pages. The CQN could also be reused by another queue while the old QP
> still points at it.
>
> Could the close helpers report the failure, so that the CQ teardown and
> the memset() are skipped in that case?
Agreed, it's a real hole. Fixing it means threading the DESTROY_QP
failure back up so the CQ teardown and the memset are skipped, and close
then unwinds a half-torn-down channel; bigger than the case deserves.
The QP is idle at that point (the HCA is disabled first), so the leaked
pages stay untouched until the rebind reclaims them, and the window
needs DESTROY_QP to fail on a quiesced QP. Leaving it for now.
> [ ... ]
>
>> +static int xsc_eth_enable_nic_hca(struct xsc_adapter *adapter)
>> +{
> [ ... ]
>
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_ENABLE_NIC_HCA);
>> +
>> +	in.rss.rss_en =3D 1;
>> +	in.rss.rqn_base =3D cpu_to_be16(adapter->channel.qp.rq.rqn);
> [Severity: Medium]
> Does firmware expect an absolute QPN in rqn_base?
>
> struct xsc_hca_cap in common/xsc_cmd.h has raweth_rss_qp_id_base and
> raweth_qp_id_base fields. The caps query in pci/main.c never parses them,
> and nothing subtracts a base from rqn.
>
> If firmware treats rqn_base as relative to raweth_rss_qp_id_base, RSS cou=
ld
> steer traffic to the wrong RQ on any function where that base is non-zero=
.
>
> Also, cpu_to_be16() here silently narrows the 24-bit qpn returned by
> xsc_core_eth_create_qp() to 16 bits.

Fixed. rqn_base is now written relative to raweth_rss_qp_id_base: the
firmware EPAT field (rx_qp_id_ofst) takes an offset and our raweth QP
base is non-zero, so the absolute qpn would land the steering entry in
the wrong place.
> [ ... ]
>
>> @@ -45,25 +813,46 @@ static void xsc_set_port_admin_status(struct xsc_ad=
apter *adapter,
> [ ... ]
>
>>   static int xsc_eth_close(struct net_device *netdev)
>>   {
>>   	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +	int ret;
>>  =20
>>   	adapter->opened =3D false;
>>  =20
>>   	netif_carrier_off(adapter->netdev);
>>  =20
>> +	xsc_eth_sw_deinit(adapter);
>> +
>> +	ret =3D xsc_eth_disable_nic_hca(adapter);
>> +	if (ret)
>> +		netdev_err(adapter->netdev, "failed to disable nic hca, err=3D%d\n",
>> +			   ret);
>> +
>>   	xsc_set_port_admin_status(adapter, XSC_PORT_DOWN);
>>  =20
>> -	return 0;
>> +	return ret;
>>   }
> [Severity: Medium]
> If xsc_core_eth_create_qp() has succeeded and a later step fails, this
> rollback calls xsc_core_eth_destroy_qp() but ignores its return value,
> then falls through to xsc_eth_wq_destroy() and frees the SQ WQ pages
> anyway.
>
> xsc_eth_close_qp_sq() and xsc_eth_close_qp_rq() in this same patch
> check the DESTROY_QP result and deliberately leak the WQ buffer when it
> fails, because the QP is still live in firmware with those pages
> programmed. Shouldn't the open-time rollback follow the same rule?
>
> As written, a failure in xsc_core_create_resource_common(),
> xsc_eth_alloc_qp_sq_db() or xsc_core_eth_modify_raw_qp() followed by a
> failed DESTROY_QP hands pages back to the allocator that the device can
> still DMA into.
>
> xsc_eth_open_qp_rq() has the same issue at err_destroy_qp. The result
> of xsc_core_eth_destroy_qp() is dropped, and xsc_eth_free_qp_rq() then
> frees the WQ buffer and destroys the page_pool anyway.
>
> Could both paths check the destroy result and skip the buffer free (and
> the page_pool destroy for the RQ) when it fails?

Fixed: the rollback only frees the WQ/page_pool if DESTROY_QP succeeded.
On failure the device may still own them.
> [Severity: Medium]
> Should this teardown be the reverse of xsc_eth_open()?
>
> Open creates the queues and then sends ENABLE_NIC_HCA with RSS pointed at
> channel.qp.rq.rqn. Close does it the other way round.
> xsc_eth_sw_deinit() destroys the RQ/SQ, the CQs, the buffers and the
> page_pool first. Only after that is DISABLE_NIC_HCA sent, and the port is
> still admin up at that point.
>
> During that window, the HCA steering refers to a QPN that firmware has
> already destroyed and may reuse. If DISABLE_NIC_HCA fails, close only log=
s
> an error, and the HCA stays enabled with a stale RQN.
>
> Would it be better to disable the HCA, or redirect RSS, before the queues
> are destroyed?

Fixed: close now disables the NIC HCA before sw_deinit(), reverse of
open.
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/alloc.c
>> index 46eb0b031511d..0b0478c64be3b 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/alloc.c
>> @@ -121,3 +121,105 @@ void xsc_fill_page_array(struct xsc_buf *buf, __be=
64 *pas, unsigned int npages)
>>   		pas[i] =3D cpu_to_be64(addr);
>>   	}
>>   }
>> +EXPORT_SYMBOL_GPL(xsc_fill_page_array);
> [Severity: Low]
> This isn't a bug, but is this export needed?
>
> xsc_fill_page_array() is declared only in the private pci/alloc.h. Its on=
ly
> caller is xsc_create_eq() in pci/eq.c, which is built into the same modul=
e.
> xsc_eth uses only the new frag helpers.
>
> The commit message doesn't mention this export either.

Dropped it, the only caller is in the same module.
> [ ... ]
>
>> +static void *xsc_dma_zalloc_coherent_node(struct xsc_core_device *xdev,
>> +					  size_t size, dma_addr_t *dma_handle,
>> +					  int node)
>> +{
>> +	struct device *device =3D &xdev->pdev->dev;
>> +	int original_node;
>> +	void *cpu_handle;
>> +
>> +	/* WA for kernels that don't use numa_mem_id in alloc_pages_node */
>> +	if (node =3D=3D NUMA_NO_NODE)
>> +		node =3D numa_mem_id();
>> +
>> +	original_node =3D dev_to_node(device);
>> +	set_dev_node(device, node);
>> +	cpu_handle =3D dma_alloc_coherent(device, size, dma_handle, GFP_KERNEL=
);
>> +	set_dev_node(device, original_node);
> [Severity: Low]
> What serializes this save, modify and restore of the PCI device's
> numa_node? mlx5_dma_zalloc_coherent_node(), which this looks derived from=
,
> holds priv->alloc_mutex around the same sequence.
>
> Other users of &xdev->pdev->dev can see the temporary node. One example i=
s
> the xsc_cmd dma_pool created in cmd.c, which is used from the event
> workqueue without rtnl.
>
> Two concurrent callers of the exported xsc_core_frag_buf_alloc_node() cou=
ld
> also interleave their save and restore steps. That would leave
> dev->numa_node permanently wrong.
>
> [ ... ]

Declined, no concurrency here: frag_buf allocations only happen from
open_channel under the adapter state_lock, and there is a single channel.
If multi-channel open ever lands, the save/restore needs its own lock.
Thanks,
Xin
