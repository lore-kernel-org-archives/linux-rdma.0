Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604839;
	b=Bu1Dd3oEK91RDMfgd0MXxSuBxKB+9lGgsfLEMlNqBE5lvjtQxlVkqPVy6hugnbQ56NoS
	 SF2Zr27Wbo+xjZuJCYN1iV4xlEeFvVgLIHcePdGoZzNguA0Hv1OeXrQagCyLgYj9vSLd5
	 S/XjwhkWqhbeLbNl+uW+2qWVEDurla88A4LPMui+bR87CLU6pyQgjSdbXU54SrJxmq7SR
	 oDR7CH8Vfn3u7y4n4Kh98icioexcnHdbcOVYZu2jbEuW9enWPFFbCdAcQ6jTyAd4mYuhn
	 6Ee4VqjZkL6un5WKgBtC+1JO+IZqk18h1+TibqXserlzcC49ZONJ1qsgLeNRecL+jlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vVtdDm8YUBeghbfT/JxpoauC+z7ywk/E+6l0u0k02jA=;
	b=JhDjS+kyokYXg4n1SnnyaBTvPHJCWCXwLsWdoxXOcli6mTnarnFFVmWt1rpmvj1vylw2
	 uzXrUnOKc529UxLa2kOjFd2BO+xu8ppYkpNkx49ExoLeLlzO0kUfLJNmzukNvvlnSQjg6
	 8d0widxtPVIEMhP0xOyFYkTfTJhlRsFjT2pwVKhfdOMkMSPqGRJn1JgaPEFFLq1vajusj
	 lED/5WPFMxvPpsOyg5d2dOPY2cWhVKIluhZX8iPDxNgqKjDPBFdk2MbYsfUw2lursFJ4C
	 0TRra+dtaIzJ8BZsqZvrBvcnEhDB4EaqhG6/Ho0CUsEbJpIf2cofK8tvbBVs7JqXMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH7SCUgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E066B606A32D;
	Fri, 18 Dec 2026 14:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH7SCUgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3531F000DB;
	Fri, 18 Dec 2026 14:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604838;
	bh=vVtdDm8YUBeghbfT/JxpoauC+z7ywk/E+6l0u0k02jA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mH7SCUggYqdDYrQvMgqL6QxNwLR57nE9HYvaO/++e//Ci54La8/ViYWWEmQixuuuk
	 qRY8H15yq6qbScYlWbQyYrnv2OoZfxDvLrVFHy7Yv3S7nB0yyWG5WClbyMNOXHqQi9
	 IEcUyFdGhr2YBsouanpX2J5oo9jssFWH8aK57siXAfdl8hLAWLq3iOSXqI0fQikClq
	 5pvgKJwlLjmYq26PAy9fuWMqehYlguuJrv4N/oeoDzUtWTKbB4/mKM1qY5/+GXgVOg
	 znTezNAt9z/TwPl4aAEC7RpR78WNLnR0IdocdKCq+VnaYmg1Cph6I5iSJHSe5+abE4
	 y5FmTlxvRA4/w==
Message-ID: <sashiko-outbox-277945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v17 1/4] net: mana: track when the HWC has been
 handed to the PF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.1@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
 <hwc-v17.47d894491436d81db492091cf21791e8.1@linux.microsoft.com>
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
Date: Fri, 18 Dec 2026 14:40:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mana: missing Fixes trailers on standalone HWC bug-fix
  commit
--

commit 240c5c5a684f1ee36a172cb5a7ed68e26ad36860
Author: Long Li <longli@microsoft.com>

> net: mana: track when the HWC has been handed to the PF
>
> mana_hwc_destroy_channel() currently uses gc->max_num_cqs > 0 to decide
> whether to send SMC_MSG_TYPE_DESTROY_HWC. That conflates PF ownership of
> the HWC with whether the VF happened to receive the
> HWC_INIT_DATA_MAX_NUM_CQS event: if establishing the HWC times out or
> fails before that event arrives, the PF already owns the HWC buffers and
> doorbells, yet teardown skips SMC_MSG_TYPE_DESTROY_HWC. Conversely, the
> device-reported max_num_cqs and cq_id are written directly to live GDMA
> state during IRQ handling before gc->cq_table is allocated.
>
> Report from mana_smc_setup_hwc() whether the PF may own the HWC (set
> once the setup request is written to the SMC aperture and cleared only
> on a validated synchronous non-zero status rejection from the PF), store
> that in hwc->setup_active, and tear down the PF HWC whenever
> setup_active is set. Keeping setup_active set on an SMC setup timeout is
> deliberate: if the PF remains wedged this adds one extra SMC poll wait
> during teardown, whereas if the PF merely finished setup slowly teardown
> still sends SMC_MSG_TYPE_DESTROY_HWC to reclaim PF ownership. Stage
> hwc_init_max_num_cqs and hwc_init_cq_id in hw_channel_context, validate
> them before allocating gc->cq_table, and publish gc->max_num_cqs and
> gc->cq_table with smp_store_release() paired with smp_load_acquire() in
> the EQ completion and throttle readers.
>
> During teardown, unpublish gc->cq_table, detach the HWC CQ from its
> parent EQ, and deregister the HWC EQ IRQ via mana_gd_deregister_eq_irq()
> so a single RCU grace period drains EQ completion and throttle readers
> before freeing gc->cq_table or destroying the HWC queues (falling back
> to an explicit synchronize_rcu() when EQ IRQ deregistration did not run
> one). Destroy the EQ before freeing the HWC CQ, comp_buf, and remaining
> HWC queues, and clear queue->cq.parent on detach so destroying the CQ
> after its parent EQ does not dereference the freed EQ.
>
> Signed-off-by: Long Li <longli@microsoft.com>
> Signed-off-by: Wei Hu <weh@microsoft.com>

[Severity: Low]
This is a standalone bug fix addressing skipped PF HWC teardown on setup
failure or timeout, IRQ teardown use-after-free in mana_hwc_destroy_cq(),
and NULL gc->cq_table dereferences in the EQ handlers.  Should this
include:

  Fixes: 62ea8b77ed3b ("net: mana: Improve the HWC error handling")
  Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network=
 Adapter (MANA)")
  Fixes: 684603842b78 ("net: mana: Add support to process throttled EQEs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v17.47d89449143=
6d81db492091cf21791e8.0@linux.microsoft.com?part=3D1
