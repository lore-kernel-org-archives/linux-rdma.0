Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417820;
	b=ZfHJZPoNqUDWsEImHjC11YHSlK50e18en+q8DvD9Zh9SuT3Yn3j8e0OnwOBdHw51s0vb
	 3YAg3Mn92/655GJnUFqbQVLZL3s2jc4ClaQkh7FblG8Qyuqskx6E25x0C2pG7TwEr0AgB
	 mFLdjUfcOXxJ/+aPeKJLZvITpQu6eIhidrZTTIhmPctMBzdV8sRN428+AagyHAl+Kfm/a
	 oYeCTgBMCJaenuzF0zb1d2e5Bjud5ink1L2qvk4FojdpE/Ml5cS9rS+H7/ewg/TFcy6TY
	 3E2ji1Y3zioB8DHWwIKzsg9mQ6IjPw5ZHC8huS6M2iTRSsdSIkm6vsTUW0bOEwH78Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417820;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PSkq5W88WM+hQ/oU3ZalEkXq4bbXsf4Dp+s2ES+QM70=;
	b=qRu52XR4b9sDuSI9noPDs5NdrUbceYP1NzquNvI2By/E1tjTrYIuYS8MOp0oDSax8B+S
	 UySIMce/nsJZOwPccF4r+NOv0d/7QLz+ANUcvismd7EgNeRIPd7WeP9i/9t7DNGIaHGgO
	 ftH6eq91qyvGrx5GLT0mVE1VSTjvU0PlS0bnftLjcBHLquK49ZLSwMwT7zWTtrNbTxDjZ
	 tc1yGHQ8nOyDqTGFoH2pHL3o57lSqctIMy2/PjJlWZ3tELzCcu9yYKLwD2c2nPHGRRn5+
	 I6KUtWhjkbvMiywvdo7rcDzoVeY1DlXMq246kLqr0T7Dj7BbqhnC6x0RGez/3B0rh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHtMC3a6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFCD606A321;
	Wed, 16 Dec 2026 10:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHtMC3a6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957351F01568;
	Wed, 16 Dec 2026 10:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417819;
	bh=PSkq5W88WM+hQ/oU3ZalEkXq4bbXsf4Dp+s2ES+QM70=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iHtMC3a6voRTpzeVpr5/0wX6Qfr29THQoTgYXqkWXCPVVwp2ZC3H0fxCoatQSHypx
	 KR88vftXp5Rpg5Nl9ImjmEuI91SIhi2pmOPVPxXCYJiG6S47VIqSYGjYmz1qhFuy3i
	 MsJpd4njyCYOl0st6aMIve9fA8XnVG6NwEbhnEMZgG+XZexeTkVZZ8B4cvDzqxisCp
	 KEeGBoB5l1jmpf1I0Q5xZaAzbsRHmhbMKGhMyLKrpCqpuuw35a973SUrlwzUZVzk6i
	 w35Uyqcpx0wmaZZ4FukJ6f3A12inxznKSU3mBB43w+r9gnoC1DpR7CqwjnYx+AJxlr
	 PwrEaD9bOKjDQ==
Subject: Re: [PATCH net-next v16 2/4] net: mana: give each HWC message slot
 its own completion state
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Wed, 16 Dec 2026 10:43:38 +0000
Message-ID: <179741781812.3136.15732745135362133713@kernel.org>
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.2@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.2@linux.microsoft.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit is presented as preparation for concurrent HWC
  requests ("In preparation for supporting multiple concurrent HWC…

--

net: mana: give each HWC message slot its own completion state

This commit adds per-slot completion state and a refcount to struct
hwc_caller_ctx, serialized by inflight_msg_res.lock. It moves the
caller_ctx allocation into mana_hwc_init_inflight_msg(). It also makes
mana_hwc_send_request() withdraw the caller buffer under the lock when
the post fails or the wait times out.

> In preparation for supporting multiple concurrent HWC requests, track
> per-slot completion state and reference counts in struct hwc_caller_ctx,
> serialized by inflight_msg_res.lock.

[ ... ]

> On post failure or timeout,
> withdraw the caller buffer under the lock so a late response cannot
> write into freed caller memory, while still accepting a reply that
> already won the lock race.

[Severity: Low]
This change is described as preparation for concurrent requests. Does it
also fix a use-after-free write that current single-request users can hit
today?

Before this patch, mana_hwc_handle_resp() checks the slot without holding
inflight_msg_res.lock, then copies into the caller buffer:

drivers/net/ethernet/microsoft/mana/hw_channel.c:mana_hwc_handle_resp() {
    ...
	if (!test_bit(msg_id, hwc->inflight_msg_res.map)) {
    ...
	ctx = hwc->caller_ctx + msg_id;
	err = mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
    ...
	memcpy(ctx->output_buf, resp_msg, resp_len);
    ...
}

When wait_for_completion_timeout() times out, mana_hwc_send_request()
goes to out:, calls mana_hwc_put_msg_index() and returns -ETIMEDOUT. The
caller then releases its resp buffer.

Suppose the reply's IRQ handler has already passed test_bit() when
bitmap_clear() runs. The memcpy() would then write into caller memory
that is already freed, or into a stack frame that no longer exists.

The new locked resp_pending and responded checks in mana_hwc_handle_resp(),
together with clearing output_buf under the lock in
mana_hwc_send_request(), close this window.

Should this fix carry a tag like the following, so stable kernels pick it
up?

  Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")

Would it also make sense to split the race fix out from the caller_ctx
allocation move and refcount rework, and send it to net as a standalone
fix with a subject that describes the use-after-free?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0%40linux.microsoft.com
