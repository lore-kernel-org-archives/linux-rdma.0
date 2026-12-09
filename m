Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789409;
	b=3C2VNFIBqZwxuNY8m+54UFgHR1cKj6Uht6lkGDAH1SrhR2oOv16dPsIxHlIo4Vh+5DWr
	 Zhgga8vnFoBjKYNA3afR5175OTQ5JPoe3kp93faDHSaIDrGDH8gkq/KPcMJBVY2lppq5I
	 M8+T0PeJykorZ+dhn7OAXT+VrWQ6bqeAGNybMVbidkXFSGWcatRJR+pzmWf1IuMBN+gNl
	 21EHc5/tmSeCYoIT+rcl1bCJq/yoVhYr03i3a6SDkIbOaw5TO8aUUmmU6eWi1d6u0iS6A
	 VcRV9zQVk8T5Lw96jn+AmYIOVHJa8KIupEuXivlQybn3S4Ah7tEOoWlJ95XjAYNlu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6S+xFvSiJMfTMQVaRkZQpGtHU461BVsdw8873tn0AOY=;
	b=xY91niAmsTg7e1b9M5Gf8Bi7KYUeLUpFHVj9ulluXvOoVRTESQpYYNcYcg/R0pl6K1f3
	 3MGstyTfKSOncVQNQayzEOBdKmT0boOtGP0IB/1OziCi81SzUUhdaicKU6ShURZ+KkRkr
	 fZ55YeNrCcqOU5Gtk+jSIQK4FkV+5GfyieNsujECAcEPKjTUAghgOOztGE44hehVVPy/w
	 zrikQVbzCoAC/mlE1ahefz4tlIZ7ylrOFlFB+MTZY189+Ar9olvOE4IlcNbQLeQJV0ACu
	 WbpKhlpEVfeQSSfpamtuvu/MJY5GBKHjZrld8iuqUTlbhXIYGKdRC+jH51k5uLHpiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y754lGmT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B63606A336;
	Wed,  9 Dec 2026 04:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y754lGmT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7E11F00A10;
	Wed,  9 Dec 2026 04:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789409;
	bh=6S+xFvSiJMfTMQVaRkZQpGtHU461BVsdw8873tn0AOY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y754lGmTPlPAkAn7wHZiNDmWLflzlrRNMRZKEyn2nJ2spYiNx6nqL6EEC2gsW0cvb
	 FIcwDo9RenUu1kmvnZc2IuZ35MTkkVc4prasWS07gecNjwvd+XBQkeFBalzXCM9Muh
	 pxqU9SyOlMA8NMHKRmIcCfQ7mF03w3U+5zF0tC0ZqgHEdA+HdEnp+SvysLezk+LblO
	 fZA1LVtvNqRm1gnoGwvNZ0ps3lD/do25vbf4onme5YzFn51EmtwhKXQiohfqt67YUS
	 JyTDuK030qHu4jAa+JFl2Tgp/mXdaj3p19EbOGTgL2hlAcyO01hlT4FNa4tx3uZ0Qf
	 V2PnU5EaFEYpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 0573A3808236;
	Wed,  9 Dec 2026 04:10:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v3] net/rds: tcp: bound the memory held for an
 incoming
 message
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179678940764.1613294.14209113657462980081.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 04:10:07 +0000
References: <20261201-h047-send-v3-1-a70043d448b1@illinois.edu>
In-Reply-To: <20261201-h047-send-v3-1-a70043d448b1@illinois.edu>
To: Weidong Wang <weidongw@illinois.edu>
Cc: achender@kernel.org, andy.grover@oracle.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, zijie4@illinois.edu

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 01 Dec 2026 23:23:35 -0600 you wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> rds_tcp_data_recv() queues pskb_extract() clones on the incoming
> message until h_len bytes, taken from the peer's header, have arrived.
> The clones are not charged to the socket, so a peer can make the
> receiver hold up to 4 GiB by announcing a large h_len, or over 1 GiB
> for a 1 MiB message sent one byte per segment, as each clone keeps the
> truesize of the skb it was cut from.
> 
> [...]

Here is the summary with links:
  - [net,v3] net/rds: tcp: bound the memory held for an incoming message
    https://git.kernel.org/netdev/net/c/9015a3b827ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


