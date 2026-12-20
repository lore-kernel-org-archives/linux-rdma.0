Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727508;
	b=Kay292zYI5WOWhM5DhO+BUpUe8OhBqaXR2SVYIanh0lF0Ea0tfe8TVk8fPBZ3tx64tS1
	 dYrIvqqcLNja/Pdcg6t750UnXAXmqdO4grV4xziMZGbMKJQuMpoVuKFxCHfwKI8faHN5g
	 nx1BqlxhyKoEzG4qxYi2sFZ0Zp+feOS/3LrHMkxvmIAmYVMhbbWs3wmZkthdK7u4lE2iP
	 o/U50S0B8BOj3Ns9O+kgpZTOhGRS4DmPvTLT9plxHVfya6X5v/M7mG0WB/gGL8AgFug4W
	 28O32fJsfsEzjjet37lt5Zl8h1WOZ7YnqvFe7HRI/6MsBTmDt5lH6fkrpyQTNbfRCMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727508;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+AaLT2XNtL+D6PR46DBiGrS4rICcrxdkQnNNRce/jrI=;
	b=GyXVEmLRqFA1bPi5EYTuY0GWpMO6MS9O+pvIQQzBkoUMuYrRfwvCwLGmEVcevlDMjLNr
	 7XED7kPyInd1pZpnlbdV9akYDKE1xQEhp7wU6jnoYRDL1oOuu2kktVpgS4B8DEFNjt8Rs
	 4u3hB82toWQCzvt84rKQU/ezvU2cmA2vT5+v6x0tIWfdLptOHhGw+AkVBB1nR9gQMimkN
	 CLX9e/RE3pqRdjX6jDB8sUa6zxGGef8SYaaQXSZhW+jc9reJ9Aji15NcsphTgSB/7RhJ1
	 etWfpoyxcaZYD0Xcl56ZGD1ejOHpd7AEJ1aeFBSKjriWBcp8t1a7egkY+auG+lrqlPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H83twD0a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20CA606A336;
	Sun, 20 Dec 2026 00:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H83twD0a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439BD1F000E4;
	Sun, 20 Dec 2026 00:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727508;
	bh=+AaLT2XNtL+D6PR46DBiGrS4rICcrxdkQnNNRce/jrI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H83twD0aYsdUS1ky3ToJYHcbA5nGHr2Ertv0gJEhrDywXC5fhqkDGhdqpP8u2LC1D
	 p9UyvCHgp7T3iyRWY21Z8THYGs8TCuUAlVO9fjrpDLrIcLhn9lz90rla2odFySYEww
	 Xs6oE0C0m3CpFEkpNcGOSKvduYFwOB3SIcUOqOSU5woB++KZ+NRyhyLeRP9Ojr0EaY
	 Vo4In/cukUu73z3EBdBHCtkb7zeds+6tpEngKhACQ7NTJA7qunXcusqhSnOKL8PBJr
	 WNH9extrcUs3YF2xnEUSx3FQp17GQmlhJFopRA9qeazouOfSf5pTuHKA2sTh2EkptM
	 bLjSg+Ji2MCNg==
Subject: Re: [PATCH net-next v17 2/4] net: mana: give each HWC message slot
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
Date: Sun, 20 Dec 2026 00:45:06 +0000
Message-ID: <179772750679.3147.10467835053543525919@kernel.org>
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.2@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.2@linux.microsoft.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit fixes a memory-safety bug in the existing single-
  request HWC path, but the message presents it only as preparation for…

--

net: mana: give each HWC message slot its own completion state

This commit adds per-slot completion state and reference counts to
struct hwc_caller_ctx, serialized by inflight_msg_res.lock, as
preparation for concurrent HWC requests. Responses are now copied under
that lock in mana_hwc_handle_resp(). On post failure or timeout,
mana_hwc_send_request() withdraws the caller buffer under the same lock.

> In preparation for supporting multiple concurrent HWC requests, track
> per-slot completion state and reference counts in struct hwc_caller_ctx,
> serialized by inflight_msg_res.lock.

[ ... ]

> mana_hwc_handle_resp(), copy the response from the DMA buffer into the
> caller buffer under inflight_msg_res.lock before reading status from
> the copied buffer, then repost the RX WQE, signal comp_event, and drop
> the response reference outside the lock. On post failure or timeout,
> withdraw the caller buffer under the lock so a late response cannot
> write into freed caller memory; on timeout, still accept a reply that
> already won the lock race, while post failure returns the transmit
> error.

[Severity: Medium]
Is this patch only preparation, or does it also fix a use-after-free in
the current single-request path?

Before this patch, mana_hwc_handle_resp() checked the bitmap without
holding inflight_msg_res.lock. It then copied into whatever output_buf
the slot held at that moment:

    if (!test_bit(msg_id, hwc->inflight_msg_res.map)) {
        ...
    }

    ctx = hwc->caller_ctx + msg_id;
    err = mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
    ...
    ctx->status_code = resp_msg->status;

    memcpy(ctx->output_buf, resp_msg, resp_len);

On timeout, mana_hwc_send_request() released the slot through
mana_hwc_put_msg_index() and returned. Callers commonly pass resp on the
stack.

The next request set the bit in mana_hwc_get_msg_index() before it
assigned ctx->output_buf = resp. With the bootstrap queue depth of 1,
index 0 is handed out again.

A late reply for the timed-out command could pass test_bit() in either
of two windows:

  - between bitmap_set() and the output_buf assignment in the next
    request
  - just before the timed-out caller cleared the bit

In both cases, memcpy() writes into the stack frame of a caller that has
already returned. After the first timeout, hwc_timeout is clamped to
1 ms, so later replies are likely to arrive late.

The old code also read status directly from the host-writable DMA
buffer and copied the buffer separately. In a confidential VM, those two
reads could see different data.

This patch closes both problems:

  - mana_hwc_get_msg_index() resets output_buf and resp_pending under
    the lock
  - mana_hwc_handle_resp() rejects replies when resp_pending is not set
  - the response is copied under the lock
  - status is read from the copied buffer

Could the commit message describe the existing memory-safety bug
directly and carry a tag like the following?

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")

It might also be worth splitting this fix out from the concurrency
preparation so it can go through the net tree and be picked up for
stable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v17.47d894491436d81db492091cf21791e8.0%40linux.microsoft.com
