Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593648;
	b=S8ta4jHtjgy8rk2hc/aGYEsjJ55gZ9lCGW/ta1h3hil5APfS/hVdSBY+SbK+wgrZ3uBt
	 3rjowP/CzLAjgeZd5W/PRZ/vhthYXwJ7p7fH1jSbQayXAUPp6JY9rke6wevbh/d2OfIK1
	 U5vBTq5rwVuj3+588OLXw+VDRlAX1UrlRod/77sCtsz+I42YIFBP4xXuoOG2+fBrQ5YXP
	 FZ6ynT6l6MLPGwpvor7lSQ3YV/oLxnzDy+Q95s+ynS6r1LWvwlnA5EHo7zA4jiSsXF8mS
	 eRoJL1a/BEj1iNHCh7bwwuaKAdMXZD5RRNflWMwv3h4LHYR75qM5arb3RYy/Y0thS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593648;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EmcqUjtA9Ha2CQKslZW2bZfhUFLrCJSTVWW3L9SljxQ=;
	b=JwN7jr1BjXzfY1NMc+CizxpjLI/A27N3ej9KougF3a4enyc6xOyitJgiV/r8GX2BTI93
	 ld8lBin1c1O4uY11XRNn67jTtEyo2+F5gKDvMnQnY6/KElmcMWZn/Fke5SrCxbST9oz4u
	 23726ip5Ua6SjRUVkBumUan19y8vs7KNbIB7XO6EX+/+9Q1bJQHSJh7SdRGtohQ/wYhl7
	 Ba3e7kmXCBRRp+2+FdMIyQAHVVo2zWYZR3kH9lIxMOf16O5k9JxWe4WdVeZU15DD30lO8
	 SGcV1wyRBzYfcydBWTfJ8oVnvf4yAWQEnF0cBEj3XF6BBu3+oIq7tDtemfjfjmf74VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpvH03gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D14F606A31F;
	Wed, 30 Dec 2026 01:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpvH03gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614931F000D9;
	Wed, 30 Dec 2026 01:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593648;
	bh=EmcqUjtA9Ha2CQKslZW2bZfhUFLrCJSTVWW3L9SljxQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UpvH03gdWsiOBtDwCA9Qr6az32B9ol340Z1fvYhLUlT662LGOT7mq7ucDd2V7rGvy
	 NudOm77BryKJoCnv1VztN+nBGn0YHrhCPVtmdRuaYJquDa+8O4CGAGcverMshXODv1
	 xtdnt2Tw04TzlLvZXMNoOWJ1IUU0BmtSzuRtmdUic5tH+AHex9k1u+BpMD1q7mVjoa
	 Fhmk/BnI6imOVXLPXb/hx3fdYSXkcgcC2uwX8hxR+oRNDrZtCxD6jQUM7DVcRXlEif
	 QoS8AadooTgBPqdAVPTWmbghl0BHblxf/n5dggXP1K2KyEY8bbDvG+fmbi3CpUzBTJ
	 mFXl/BEeeBupg==
Date: Tue, 29 Dec 2026 17:20:46 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sahil Chandna <sahilchandna@linux.microsoft.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, kotaranov@microsoft.com, horms@kernel.org,
 ernis@linux.microsoft.com, gargaditya@linux.microsoft.com,
 mawasthi@linux.microsoft.com, kees+treewide@kernel.org,
 schakrabarti@linux.microsoft.com, leitao@debian.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net v6] net: mana: Avoid waiting on dead HWC after
 device reset
Message-ID: <20261229172046.33bc4dbf@kernel.org>
In-Reply-To: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
References: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 03:26:15 -0600 Sahil Chandna wrote:
> After device reset is issued due to TX drain timeout in
> mana_dealloc_queues(), hardware channel (HWC) state is non-functional.
> However, the driver continues to issue HWC commands (mana_disable_vport_rx,
> mana_fence_rqs, mana_destroy_wq_obj) which will each wait for a
> completion that never arrives.

Bots tell me this no longer applies (besides the first sashiko report
looks legit at the surface). Please respin.
-- 
pw-bot: cr
