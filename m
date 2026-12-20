Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778457;
	b=JWl90kl8rnWDIAE8F3UmyttaFNntG0QXaQuLe+/iK92Gryd6LX7XEl/SF4o5EH63RkCf
	 QG2Xh7vCoUFPWNCxtCRh5HD6TFbJ2VWU/e20DNhX81uNIOB5PZ9i1X1R3WsUKDZUCDZJU
	 LiJ3zaG/dAE4WZr8jIqzwQ7f9YlDn2OmZpuSq94pHq0P66dTRpQ3w6KMIojGFuDsOrOmW
	 4kQfOlC8RXyaJyANlB4UR86kpbcAhrBWwFy7sLpVdhT3n8yTl2pkHvjKL1/XaYTu5huwQ
	 Fh3JyljWV+ov1pdF6CGlr4jUa318mtRusXqSrCqVLz1ud6mmyXthXBF3+IeWk6xK1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778457;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=MaaPwDBQRuazU2/1GaBg8TB8s9m6x+qgJ/gelfThwkI=;
	b=sWXFfnPAibRoe1zCRdzrK5SOpNZCZD12zI+RKMCsKLuBWQvCV08iki+Cdj1XqC2m0rVO
	 bInmSJ2jmL5sZId6LoShAEXgQVN3x78+YiM9yH9zsITWVFfNwditXQ8kX98OJKNjPB9Lg
	 G6BlS8cisaK4PR8x2ad4ZUogw4q38IplgRAeo0sHKiqL/izlRun2sD3BIf/vRUtBwrY8L
	 vPgOc+u9ZM8q4mQP2m7kS5WYlaL5JiSOCQ3X+ipcSAk0LhIm3XoInnO8IMjvu1p2A9/Q1
	 qltVZiLcwSyES3ZsZgOUkc9fnbcQSuFvl3PS/Ji7gP83YRwsUCzrrJBMbcx3UXedwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VvPxY6TO;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2278060A260F;
	Sun, 20 Dec 2026 14:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2278060A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VvPxY6TO
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 851C820B716F;
	Sun, 20 Dec 2026 06:54:08 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 851C820B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797778449;
	bh=MaaPwDBQRuazU2/1GaBg8TB8s9m6x+qgJ/gelfThwkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VvPxY6TO2OEQ1ky4PvcXnfkVPd6U/n7bO4zImBUtZm/DIkHOPPi5ls3+OMxVJsVAS
	 sgy+BQhwTxCURyh3vabdLwoNCtqCwaq13Xj2Cil+CfQUWFp4S0STDtp/kZqYv7sZtv
	 A3mhvrNtC1Kkhq4NoYM1G2rC50zjMZzzZGsLhgVA=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	weh@microsoft.com
Subject: Re: [PATCH net-next v17 4/4] net: mana: add dynamic HWC queue depth with reinit path
Date: Sun, 20 Dec 2026 14:54:03 +0000
Message-ID: <hwc-v17-sashiko-reply.2734944c348ad250bc89a6d56bbe5f79.p4@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179772751048.3147.3922437943048142635@kernel.org>
References: <hwc-v17.47d894491436d81db492091cf21791e8.4@linux.microsoft.com> <179772751048.3147.3922437943048142635@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review.

We will respin the series as v18 to address both Medium findings below.

> Before this patch, HWC_INIT_DATA_MAX_REQUEST and HWC_INIT_DATA_MAX_RESPONSE
> were read but never used.

Good catch. Re-checking the existing callers (mana_gd_create_dma_region(),
mana_ib_gd_create_dma_region(), and mana_hwc_test_channel()) confirms
that HWC_INIT_DATA_MAX_REQUEST is the VF->PF request size (SQ) and
HWC_INIT_DATA_MAX_RESPONSE is the PF->VF response size (RQ); the
parameter order passed to mana_hwc_create_wq() in mana_hwc_init_queues()
was pre-existing swapped, and mana_hwc_rx_event_handler() strided by
max_req_msg_size instead of max_resp_msg_size.

In v18, we fix the pre-existing RQ/SQ swap in mana_hwc_init_queues(),
track max_resp_msg_size separately, update mana_hwc_rx_event_handler()
to stride by max_resp_msg_size, and keep the standard 4096-byte
bootstrap limits (with a warning) if a PF reports non-4096 maxima rather
than enforcing smaller PF-reported values. With max_req_msg_size kept at
4096 bytes, the v17 underflow workaround in
mana_ib_gd_create_dma_region() is no longer needed and is removed in v18.

> This tears down a live, tested bootstrap channel during a normal probe
> or resume whenever the PF reports a depth above 1 that fits.

Agreed. Because ESTABLISH_HWC passes ring base addresses without sizes,
the EQ, CQ, RQ, and SQ descriptor rings are already fixed at 4 KiB
(MANA_MIN_QSIZE, sufficient for up to 8 worst-case SQE slots), so
tearing down and re-establishing the SMC channel during normal probe or
resume is unnecessary.

In v18, we replace mana_hwc_rebuild_channel() with in-place host buffer
resizing (mana_hwc_resize_channel()) immediately after
GDMA_EQE_HWC_INIT_DONE in mana_hwc_establish_channel() and before
gc->cq_table publication or any WQE posting. Only the host-side slot
bitmap, caller_ctx array, CQ completion buffer, and RX/TX message DMA
buffers are resized; on allocation failure or unsupported PF depth or
maxima, the bootstrap depth-1 buffers remain intact without tearing down
or re-establishing the SMC channel.

> The new code here is not wrong. But three changes look like fixes for
> the existing depth-1 bootstrap path, not for the new rebuild path:

We are keeping doorbell validation, hwc_init_in_progress gating, and
deferred HWC EQ IRQ registration with Patch 4 in net-next because they
harden the initialization boundary directly exercised by deferred EQ
registration and in-place channel resizing.

Regards,
Wei

pw-bot: cr
