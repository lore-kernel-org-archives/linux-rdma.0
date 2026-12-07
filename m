Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610547;
	b=GGbR2K2SFtN1lrZV0z3OkfE58gFuIV4WssFFUo0nTWMjms9iNs3+IENQjy2G4VpjEtys
	 QU+j+cfxvB7KEhT2l7eC7idwnwaB5VKUssA/JrnieTqLMZlyW/fnjrh2wTM8qJofypF9r
	 CTZI2cEeeJLcDQZn63mRt8nwqb9wn7zhaKGdVgiS+8TaLtzTumWesg/BfUwuACHpBsmTH
	 jTdNDqgSg8MCLAUJirtm2dsXoYl6bHIGLor2n7KUwiDT7LEDKnNHFIluyHlb/38VMD8ii
	 fF9SK4S/UrhDK7peQZqv3qygoW9OpCWvSX4vhv7zVtmibOpyGXcIwc/LgG6z/9GpInA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610547;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=RjVulSPgZ5uFAUr2wpI2OsPIp8TDw/0cPI9NX8s6/TM=;
	b=1h60wS0gPGHYktXq5CXLE+yP9fp2/rBBz0x+wTV6SYsjNKUvaihUb9YHHW7s/JQOTZGB
	 jFATcLShKZ8Uts+D5+vC77X5eLvI4tyZGwtyh46MJnwBrBykClaiZSLYrKKS7HtJGCpaZ
	 zkeW8mvn0sIPEJud+TdyTZazY055BkiiPtyXpQJEjn74+bs4V9Hn+B0etiWpb7HPNoZtU
	 A6zxakpPG6ZaWRAdQgsLzHjuTSCVGjxdYzrW6KocqCUhS2zLbg79z0AXnZPmuYJF/qTlb
	 2Hh8r+NvXsjRuaWsxnrqjbWZOlz9D9wt4jLCyWE6z7M7cUMuM51j8XpEh8Mgshpdu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="d7/6G4SA";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED19F606A33B;
	Mon,  7 Dec 2026 02:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED19F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=d7/6G4SA
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id B87F120B717A;
	Sun,  6 Dec 2026 18:29:03 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B87F120B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796610544;
	bh=RjVulSPgZ5uFAUr2wpI2OsPIp8TDw/0cPI9NX8s6/TM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d7/6G4SAI8AxAs4T8u244MaHTNZsbQs6zypvOJVkG7iOzADfhhvbezPR+Yqc1Q65i
	 66/eVr7GUbFA6zMw9zt4xdmOUj3hXhsfCGtHr2BXABV8+p40eGTa4HwBzgemH1EGeZ
	 /DrQ/4RP3zqsBM2p0Trq7ILec3DRREiK/tRPTAIk=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@google.com,
	andrew+netdev@lunn.ch,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	kees+treewide@kernel.org,
	kees@kernel.org,
	mawasthi@linux.microsoft.com,
	weh@microsoft.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v13 4/5] net: mana: support concurrent HWC requests
Date: Mon,  7 Dec 2026 02:29:00 +0000
Message-ID: <20261207014109.hwc-v13-sashiko-p4.weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179644540271.3146.18279457892801319193@kernel.org>
References: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.4@linux.microsoft.com> <179644540271.3146.18279457892801319193@kernel.org>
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

On Sat, Dec 5, 2026, netdev-bot+sashiko@kernel.org wrote:
> Can a destroy be reported as successful here while the device still has
> the object programmed?

Zero does not mean the PF acknowledged the destroy. For MR teardown,
the relevant question is whether the old rkey can still be used. Under
the PF timeout contract [1], if the VF has not accepted a posted
command's reply within the full normal response interval, old client
DMA has stopped and the old key cannot grant access again. That is
what lets mana_ib_dereg_mr() unpin the pages. Always returning
-ETIMEDOUT instead can leave an exited process's pages pinned.

The deadline is measured from the VF's successful post, after ringing
the doorbell, not from an assumed time when the PF fetched the WQE.
As in upstream, a timeout update does not rearm an outstanding wait.
A reply the VF already accepted is preserved even if the caller runs
late. A reply written by the PF but not accepted by the VF before the
deadline is covered by the contract; an unanswered old create cannot
grant DMA access later.

A later post that crosses the deadline has its own interval. It can
keep the channel READY, but the timed-out destroy's target predates
that post. Only when the timeout covers all submissions can subsequent
teardown finish without posting. Slot pressure, a local post failure,
or a reset notification alone never authorizes unpinning. Ordinary
requests do not get a synthetic success, and the HWC's own buffers
still need a DESTROY_HWC acknowledgment.

I agree with the narrower point about a PF that only uses the 30-second
driver default. Upstream establishes how long the VF waits, not that
expiry revokes DMA. The capability bit advertises timeout
reconfiguration, not revocation. V14 leaves the timeout policy
unchanged; neither that bit nor the VF-side tests prove retirement
for a default-only PF.

[1] https://lore.kernel.org/netdev/SE3P153MB1848D599C3CD236EEBA52DC3BB4F2@SE3P153MB1848.APCP153.PROD.OUTLOOK.COM/

Thanks,
Wei
