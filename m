Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778455;
	b=4+hyz1y1nJWD1PcMfKVI7wlD1/8ejRXyLpDPbWISb/C8t0eHoTs4XEuAQbiZjte1OxqI
	 2yw+SN54+h2kVUiB7Vc0VlrH/hYYoAEACk5AcEzMRcZkS3pfUnGH3eMIhfPw+NshGqdVh
	 ClLDVwlJyeWpVis13cq/SdSF694JwoVtXOwEORugEFxV5sRcRdPsQSyaOxvWidOI/qXhY
	 ViuT/SqKvlYqj/i6dEdVtkuYJ7bYHWSujfTPs/C4d8N7Aw+szlAsL45j87qrgtFyLyrwD
	 lOR/50I6QQinTGtj9cTt5kOi7wzpNSiH3Bb2z5Se16IErLUBDxUNtmFWPnejcLn08zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778455;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=OtkkDZ5aCjCQq9CwktYo26AoTk5sOFe4tI3a6oemFKE=;
	b=G0rin6s3Nnr67eUsVYBbCJmazECGqpsbCiMtS0of98OoaX0no0jqxZC1ifntOe3pRlZ7
	 GRZ+CmdsOKDEcP5jGrY0fFdpzycDyKO/nedNqhHIfBc6IElBJmEOElNIzwpJZGMrjJNs/
	 g5SaMHnlryRC8HeGg3+K+Yz0GMazL/osZkvJYTKBYT/yazRG0pBsr2k66EM5gNgtgBv8D
	 FI315KSHbXIOJunN2YVwJB2c3uI5KopDHoERzNm760uqbffKCy3xLfAuY3blD2SeoTRdm
	 NFQkOnn2cQo9TjCYCi/Wl4V7ImUVsdxqQ4sxwmumpzX9AtkTMWpY7ohIUq+mmUEN/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MdwwAvxb;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21EAD606A6A7;
	Sun, 20 Dec 2026 14:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EAD606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MdwwAvxb
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3108620B716B;
	Sun, 20 Dec 2026 06:54:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3108620B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797778448;
	bh=OtkkDZ5aCjCQq9CwktYo26AoTk5sOFe4tI3a6oemFKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MdwwAvxbdnxo3+VVjVo6ySfFANGR7hPRKkgod3z3CtQDC+EiI2MhQycXiKTwauh1Y
	 1yM33yZGwjvEROfD0XnU/qdWLyTwsFx61VcKKD092I6LuWtTbNtIUYvpUVPzLnKX/a
	 tYor8/yq9vOEDlJBkGsOcUb/npNkZRUZ2hsVzbOc=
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
Subject: Re: [PATCH net-next v17 3/4] net: mana: support concurrent HWC requests
Date: Sun, 20 Dec 2026 14:54:02 +0000
Message-ID: <hwc-v17-sashiko-reply.2734944c348ad250bc89a6d56bbe5f79.p3@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179772750869.3147.12933934920491274036@kernel.org>
References: <hwc-v17.47d894491436d81db492091cf21791e8.3@linux.microsoft.com> <179772750869.3147.12933934920491274036@kernel.org>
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

> Can this timed-out slot ever be reclaimed if the device never replies to
> this msg_id?

Quarantining a timed-out msg_id until either its late reply arrives or
channel teardown runs is intentional. Reusing a timed-out slot while the
PF may still deliver a late reply for that msg_id risks corrupting a
later caller's buffer and completing the wrong request. Once any slot is
abandoned, queued waiters switch to bounded waits on the clamped
hwc_timeout and fail with -ETIMEDOUT so existing PCI recovery paths
(such as mana_gf_stats_work_handler()) can trigger service recovery; the
absence of .schedule_serv_work on CDX is pre-existing bus behavior
outside the scope of this series.

In v18, we update the commit message to state explicitly that a
timed-out slot remains quarantined until its late reply arrives or
channel teardown runs.

> Is it intended that a device-supplied timeout of 0 is now ignored?

Yes, that is intentional. A value of 0 is reserved for
mana_hwc_cancel_timeout() during reset and teardown fail-fast handling,
so ignoring a device-supplied 0 prevents normal timeout updates from
entering permanent cancellation state. In v18, we update the commit
message to document that a zero value is ignored for this reason.

> Does this log suppression rule still match the new teardown ordering?

Keeping mana_need_log() returning true for -ENODEV and once
gc->hwc.driver_data is unpublished is intentional so unexpected errors
after channel unpublication are not silently hidden. This affects only
log output, and changing the broader mana_need_log() policy is out of
scope for this series.

> What happens to a device reset request that arrives before this
> publication?

Keeping a newly created HWC private until mana_gd_test_eq_hwc() succeeds
is intentional so concurrent senders and service reset paths cannot act
on an untested channel. If the PF stops responding during this window,
mana_gd_test_eq_hwc() times out and unwinds cleanly. Deferring
mana_serv_reset() across mana_gd_resume() (analogous to
GC_PROBE_SUCCEEDED during probe) is pre-existing resume behavior outside
the scope of this series; note also that in v18 Patch 4 no longer tears
down and re-establishes the SMC channel during probe/resume, keeping the
unpublished window limited to a single channel setup.

Regards,
Wei
