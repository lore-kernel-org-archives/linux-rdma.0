Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480928;
	b=Lo19ObGTJMquuDkHxNJZMdSK3egv/udikv7MFVjXZvoC1WiFVezjKWxxrIf/4S1AWrwi
	 M0M41sxLmqTV1M/OivNSGikxrl6eMT8jYIzc4A1kARilZaSJ9NTv4Mx0FhFu8m7+Snqri
	 AAg2YU5XPxzQdtV28pZJ2+N+tfA+YCobnt2RBeA57i3MkYcn2ApngHqbrc+GMOdvVU+hl
	 WbQMLu231r6FRtTqlhupSFBWC0rSLE+sisDa37iaA5k6YohlZwQxB5K1zjllThm0RQQxQ
	 Mt7l4yIoQ7cnzspykH9F5m7BMY9rFQh6PlKJg7p49SHWKysbT7i8Qt3wspMel2OMQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480928;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=GTabusRUh62lVXfzInncnS0w2NVJBAYiCfw0hSkzGs0=;
	b=q18Bp2qnQIhgC2C2FCRRxz2IpU7tJup1iFHdIyMHjIEbOPpHb7pQfg6i80Cndi4Enpmm
	 epf01BSOMEYrvuS6H1C8bZoHpIkdss5cd5XJglc3K9N844H0vAjFv/2MB2YyUyo/7KJrk
	 6EIGH/bQ0XWzSGtaeRfo/ZWz5vOBSO/catcejeumVLolfbRBJoQxtC9hDLeWAlNzJHLSP
	 fN8QzzkrmX00/n6Oba3b1Oj6p/XWVDj3PToqRRitV/FIT6xb0fZyJIBmBsSa4GqzYpSIZ
	 UI5xMeC49W8bQ+jdEakVSHCKMQdsBXxjb4MGp4/Asd/OFwLIsjEZX9fYSWZAEVGAd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jHzHG6PU;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C11D606A327;
	Thu, 17 Dec 2026 04:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C11D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jHzHG6PU
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id DD0BE20B7175;
	Wed, 16 Dec 2026 20:15:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DD0BE20B7175
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797480926;
	bh=GTabusRUh62lVXfzInncnS0w2NVJBAYiCfw0hSkzGs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jHzHG6PUfqR5vGv+q70hnZzCFHxNnfDOIpYtyvL39YnqO7KY8LQzPZmBNtqjqTDJD
	 NoEPBzohCc9mrpaOHvrQ76F7FTRXmZ0vdjf+Knd9YnETVPqkqPiGHSxt/7DqrTaXgZ
	 BBl8qmUr32UNxRR3NWE0ZAZtTThBf5se60o1JzNc=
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
Subject: Re: [PATCH net-next v16 3/4] net: mana: support concurrent HWC requests
Date: Thu, 17 Dec 2026 04:15:14 +0000
Message-ID: <hwc-v16-sashiko-reply.e9f756a59a4d122febe8e801c2e5a622.p3@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179741782007.3136.4095936945373520615@kernel.org>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.3@linux.microsoft.com> <179741782007.3136.4095936945373520615@kernel.org>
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

We will respin the series as v17 to address the healthy slot-waiter
timeout regression and the timeout debug-log issue below.

> Can requests to a healthy device now fail here under contention?

Agreed. Bounding healthy FIFO slot waiters with a single hwc_timeout
budget starting at enqueue can return spurious -EBUSY under normal
contention (especially at depth 1, and even more acutely after a late
reply brings abandoned_msgs back to 0 while hwc_timeout remains clamped
to 1 ms), and callers do not retry -EBUSY.

In v17, mana_hwc_get_msg_index() will keep queued FIFO waiters sleeping
unboundedly (schedule()) while hwc->abandoned_msgs == 0, matching the
original blocking semantics on a healthy channel. When any in-flight
request times out and transitions abandoned_msgs from 0 to non-zero, all
queued waiters are woken immediately and switch to a bounded
schedule_timeout() clamped to hwc_timeout (returning -ETIMEDOUT if slots
remain quarantined). If a concurrent late reply brings abandoned_msgs
back to 0, remaining waiters return to unbounded FIFO waiting.

> Can the choice between -EBUSY and -ETIMEDOUT here race with the slot
> holder?

Agreed. With the v17 change above -- where waiters sleep unboundedly
while abandoned_msgs == 0 and only enter bounded schedule_timeout() once
abandoned_msgs > 0 -- this expiry race and the -EBUSY return path are
eliminated.

> Does this debug message still match what was applied?

Good catch. In v17, mana_hwc_set_timeout() will return a bool indicating
whether hwc->hwc_timeout was actually updated, and
mana_gd_verify_vf_version() will log the dev_dbg() message only when the
update took effect.

> What happens if the device never answers the timed-out request?

Quarantining a timed-out msg_id until a late reply arrives or the
channel is torn down is intentional. Reusing a timed-out slot while the
PF may still deliver a late response for that msg_id risks copying the
stale reply into a later caller's buffer and completing the wrong
request. On PCI, the resulting -ETIMEDOUT triggers service-work recovery
via mana_gf_stats_work_handler(); the absence of .schedule_serv_work on
CDX is pre-existing bus behavior outside the scope of this series.

> This isn't a bug, but the quarantine looks like a fix for an existing
> problem, and the message only describes it as a mechanism.

We are keeping slot quarantine integrated with the concurrent HWC
request model in net-next rather than splitting it into a separate net
patch, since the per-slot reference counting, waiter handoff, and
channel-stop draining in Patches 2 and 3 are designed together.

> This is a pre-existing issue, but the newly exported helper keeps the
> old semantics. It reports hwc->max_req_msg_size, which sizes the RQ
> buffers, as the request limit.

As noted, at Patch 3 both bootstrap limits are 0x1000 so the two values
agree, and Patch 4 updates mana_hwc_get_max_req_size() to return
mana_hwc_tx_msg_limit(hwc) together with the rest of the PF-reported
limit enforcement. Keeping the limit-semantics change in Patch 4 keeps
Patch 3 focused on concurrency and lifetime serialization.

Regards,
Wei

pw-bot: cr
