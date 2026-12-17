Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480930;
	b=jIJuASrh7G6ykOIV2c/U3ha2waFj61Kt4/xQCpsd5v2Pv/DHSAKKC4KCjLxT2OR7GWJZ
	 x9fEE62K6lUwqqKbsbJo5BO8cMEXj0/e8LIm4I/Xh8vTJabbhBJuxLGhPdaIPV7d81yzY
	 Uv9ArPaj/YDXn5pW38d8yBrbts1wNEgpyrdc3ROaIUXNw/5WNXlQ+/r9sUAxbwIGSnjpA
	 Wk2cWsZDHu2coc5E3C5sTXNOwTkQ0Us1XXKhFkrHc0TcMYO5pjuL9f3bh9uR9LdWlKPkr
	 iXxrd7qsvwPqPAuIBWUOarqIVvp+ntUVsxxHuCdTqWoqSkhm2YvqVvPX2UXB8LD6+hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480930;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=xZd0BOZtjIS8u1j551DjQAiyLwISR8yoQBQ6f1W4Pq4=;
	b=eunnErFAM7s3qwBsQivEdwjXP0bvLKPRyR0mRhJa5RiAZ5AG2DVep5nVqBL3LEchTbh2
	 hniMC3Vz7rUxL2+DE+LTuBW5E3qTPHefBbi51Gp/cTKpUoWwE6e6Uofzp36u7o2dNfit3
	 WxGiAUJa2gHS4t+sOFVk4BXLlPmPWLtmWh+MC8OyNB+a97RAfxGF5wrG2gp0BU4GJRmtd
	 Nl3dxR+MCrdVPTjipP6mi664yFeOw2jYE4XcA0C01Y6ugdtNK47KwDXXuLh+OIciEpjjZ
	 cqFk0XS4vhctqgaOLHW4+tOqkcos8F7ggYmBmL1WCx2lE5y0WMlytn9uxnQU/0eF1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MaHBlper;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D2B4606A32F;
	Thu, 17 Dec 2026 04:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MaHBlper
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8561420B716D;
	Wed, 16 Dec 2026 20:15:27 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8561420B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797480928;
	bh=xZd0BOZtjIS8u1j551DjQAiyLwISR8yoQBQ6f1W4Pq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MaHBlperz1P2Fls37SVCiZRymzCnZo+opztXRdFwidu/W+I+W13HLqBN3MhJkE+P0
	 jM6kXrskVA2/R04KF07FzGZc2+ytafiVVnkmU/K9WT/nqPWeq7+SR0O5fpH4nM16KL
	 JdqF+kSeHUQSLdeaZi4I+CLLE7nVDPQVi1ylCTSc=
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
Subject: Re: [PATCH net-next v16 4/4] net: mana: add dynamic HWC queue depth with reinit path
Date: Thu, 17 Dec 2026 04:15:15 +0000
Message-ID: <hwc-v16-sashiko-reply.e9f756a59a4d122febe8e801c2e5a622.p4@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179741782199.3136.17674351232092291332@kernel.org>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.4@linux.microsoft.com> <179741782199.3136.17674351232092291332@kernel.org>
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

> Is the crosswise mapping of the PF-reported limits documented somewhere?

Yes. This matches the existing upstream MANA HWC firmware contract
already encoded in mana_hwc_init_queues(), where the PF's
HWC_INIT_DATA_MAX_RESPONSE (stored in hwc->max_resp_msg_size) sizes the
VF SQ (TX) buffers and HWC_INIT_DATA_MAX_REQUEST (stored in
hwc->max_req_msg_size) sizes the VF RQ (RX) buffers (named from the PF's
perspective). Patch 4 preserves that exact mapping, normalizes omitted
(zero) PF values to the 4 KiB bootstrap defaults, and enforces the
PF-advertised limits rather than overriding smaller PF-reported values.

In v17, we also add a minimum-size guard in mana_ib_gd_create_dma_region()
against a PF-reported max_req_msg_size smaller than a single-page
CREATE_DMA_REGION or ADD_DMA_REGION_PAGES request header so an
unexpectedly small PF limit returns -EINVAL instead of underflowing
unsigned arithmetic.

> The commit message describes this as hardening for the new reinit path.
> The issues it fixes also exist in the current depth-1 bootstrap path,
> which runs on every probe and resume. Would it make sense to split these
> fixes out with Fixes: tags so they can go to stable?

These checks (doorbell validation, hwc_init_in_progress gating, and
deferred HWC EQ IRQ registration) are tightly coupled to the multi-phase
teardown and reinitialization lifecycle introduced in Patch 4. We are
keeping them in net-next as part of this commit rather than splitting
out separate net backports.

> This isn't a bug introduced by this patch, but this patch makes it much
> easier to hit. When mana_smc_teardown_hwc() fails, does
> mana_hwc_teardown_queues() still free the ring memory the device may
> still be using?

As noted, freeing HWC DMA rings when mana_smc_teardown_hwc() fails is
pre-existing upstream behavior in mana_hwc_destroy_channel(). In
mana_hwc_rebuild_channel(), if mana_hwc_teardown_queues() returns an
error from mana_smc_teardown_hwc(), rebuild aborts immediately instead
of re-establishing on top of a failed teardown, and clearing
setup_active intentionally avoids running a second 20-40 second SMC
teardown timeout on the unwind path. Designing a safe DMA-retention
policy for failed DESTROY_HWC teardown across probe, remove, resume, and
reinit is broader pre-existing work that we leave out of scope for this
series and will consider separately.

Regards,
Wei
