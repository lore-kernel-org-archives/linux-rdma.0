Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480925;
	b=uzyJGIopOw7TwWgeG2bo6LGKJQzMmhXsQbjA5RvVX2MXk4y62FP0E9Wit3qO+u0uW4wb
	 zxnQyx+l+f9f9B1ix/H5x7yxYLASEDV9fdi+QYu1hTNmgH1XevAAKpDNKPsKed0ml13vV
	 h/M4kkEf8DBQYaqQbp2YwEZixhcuDLBwgVZZfwJ0AiTHER+1+0dxEbtc+2+zlQbF5E6OR
	 KPxHpcOBmQu0M+HA4UtGIZGd2POBcZiFmOklV9yDjz60LXkFmjibjh/W0O4ASf5qONY8A
	 hVxvkIfAb2S0IzTXzh51pRWBofcvj7EzL4wxYHiJsLiAmToFG1V7OjHcM6//CSjEiIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480925;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=Akxr1sV4bYDgRSRQd0yb96v0MbwWz4GFZ6rcgXVUDOE=;
	b=qydQgUFVt5eEFtc60A9L4d9H81sZzA33lgQfZlTVvRMtOiwwXBOvCuL+JxmQGyw6NFbf
	 MuoJWKe5fRGk5hOEnsJO4adGyrBLytCNfHbUGol9qZ8OicjwDgPqol/7AdKo2FFI6qNgg
	 WvCOZYmu+Gspuwybc6EjjbyHF9EwlDaLwk3CDXocpQxIhSUyUSPMFe8GqL78d3y2z9C5e
	 H3sepxxzfLq52xpME1FQoqT6+7BmpBYo0O5jgQ7CUhdYHSzTMWxDbtObDyOkr2HHZaP6v
	 jIEbnvqKGLXnAoPuNWb7ceFXyNSgB15sCAxi+R8ia1Lfzz4K23pO2+0Hkp1F+VINkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eQpoqbzO;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CB59606A322;
	Thu, 17 Dec 2026 04:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eQpoqbzO
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3352720B7169;
	Wed, 16 Dec 2026 20:15:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3352720B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797480924;
	bh=Akxr1sV4bYDgRSRQd0yb96v0MbwWz4GFZ6rcgXVUDOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eQpoqbzOmTfmROpOfBHi3+YmmI+0xAbppF3EHHqLca+G9by87RypcaSZzHggF6v5B
	 gPgf4iWNsk2hVfpO+cCZ3G4ciVX2JGnIg72C7zgXaqbjm8sck0AR1r3ETylLesy7kM
	 v0AjkcNHpDWYmVoNcVKgPJedNWxxLcJEClNPrKLw=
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
Subject: Re: [PATCH net-next v16 1/4] net: mana: track when the HWC has been handed to the PF
Date: Thu, 17 Dec 2026 04:15:12 +0000
Message-ID: <hwc-v16-sashiko-reply.e9f756a59a4d122febe8e801c2e5a622.p1@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179741781623.3136.14799115143441588271@kernel.org>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.1@linux.microsoft.com> <179741781623.3136.14799115143441588271@kernel.org>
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

> Does the "even if EQ IRQ deregistration exits early" part of this
> comment hold?

Agreed -- the comment and commit message overstated what the added
synchronize_rcu() covers. If mana_gd_deregister_irq() returns early
without unlinking the EQ (for example, in the pre-existing
mana_gd_query_max_resources() failure path when num_msix_usable becomes
0), a grace period before teardown cannot prevent a later interrupt on
the still-linked EQ from reaching freed memory.

In v17, we will tighten the comment and commit message to state only
what the grace period guarantees (draining EQ completion and throttle
readers after unpublishing gc->cq_table and detaching the HWC CQ), and
collapse teardown into a single synchronize_rcu() by having
mana_gd_deregister_eq_irq() report whether it already waited for an RCU
grace period (running a fallback synchronize_rcu() only if it did not).
The pre-existing num_msix_usable == 0 teardown bug is outside this
series and will be addressed separately.

> Does teardown actually run in the timeout case?

Keeping hwc->setup_active set when mana_smc_read_response() times out or
sees an invalid header is intentional. If the PF remains wedged,
teardown does pay an extra SMC poll wait, which we will note in the
commit message in v17. If the PF finishes processing a delayed
ESTABLISH_HWC and releases the SMC aperture before or during teardown,
however, attempting DESTROY_HWC gives the PF a chance to cleanly tear
down the HWC instead of skipping teardown silently.

As noted, freeing the DMA rings after a failed DESTROY_HWC is
pre-existing driver behavior; changing that broader teardown/DMA
retention policy is out of scope for this series and will be considered
separately.

> Should this patch carry Fixes: tags?

This patch prepares HWC ownership tracking and teardown ordering for the
net-next concurrent-HWC and dynamic-depth reinitialization series rather
than targeting net/stable as separate standalone backports. Keeping it
intact in net-next avoids splitting tightly coupled prerequisites.

Regards,
Wei
