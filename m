Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532008;
	b=PO+Bz10crVAK97q8UU8Qwtkh0qf2vIuPWOJvrtyCUXKWoLvLUEWsSxSvmwfCzRsO8Yoa
	 2LtlONfRAwnpzvORAl1tIZSLsoy3nZa/vQMsjgLUOcppuQlTaD0TkT+HXIYHMDsI03vtb
	 p/4IZDwUSu+STH9GtBDOwCruNnVxBuwRQ3x6nuK7mpl6ecBFzmCb/A9ey6BYbNHUYPV0f
	 sbQQBMRdJW/oviE5vbmRz79KPlR6eX9Wunz21pgmuq0NISl/ZGeIhrhcLQRCmXH+UgPWI
	 zAAiU1SWXjHD821JBUIN7ii+B664haCjK1TPM0dul+9vUy+O0KWmX18zzh2mXXI7/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XgZyJLh990hx8+rsw196wk2QY/wEa2Cu67ENlpRvoqo=;
	b=RfO7Ala+jz1ykUzArhvFqooZTf+hMhwUKMV+0ZTqzDUKEbqUCRXrkX1ezW99Qz+g9FBL
	 KRF9jguulMTbKXmQ4kgg4SOhZF4A8ZpaCi2fLUOLMD9raAAoA9XStTvQoNfQe25+klCsT
	 t9iqYk7wMvRBZoAq+Ldqe95cqUg1ieX/i0N6iNhLlBVzXc9doMqJLLP5d2Jz6nG/4k/tJ
	 EasQUebes/1ETCzgYK4OvnWydAbajBi62Mhh3dkQ4FPG4YC2o2wJX3MqvTJs/j4yYiKal
	 MkiBcHTqEKAtYJI9Mh8+Hk9D9b2g31rN085jQNZN7oPctMu6GsFWbETv42WMHvn8vgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU6WYE3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114B8606A686;
	Sun,  6 Dec 2026 04:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU6WYE3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C4E1F0092B;
	Sun,  6 Dec 2026 04:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532007;
	bh=XgZyJLh990hx8+rsw196wk2QY/wEa2Cu67ENlpRvoqo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IU6WYE3pxZR/ruFQQCE9PWZVuA1ut2CuyFxA9WHN/2zMwXS2hDYiIBcC1LGFLtKFM
	 BvIAftWJE6v3E2TfIr43+tEaq87Q/posbA3ELNZqxtgJzQjirp2X/ooohPuVSsCsu6
	 RybrAuf77Ce1o74wEoZ5IGP5AhdefRJen8sspAqBmwQquPXyMchJ684Gk2Tt9HHvGY
	 AqS2hYg6RtNW4DNiS+NBVUQ0mIcdsMoRlHaLVTSnuCdKvAia/0HoNXBlV32ClYSVOq
	 O74mVA9lo55DUWMfgw1AeTiOi64euCLHW+pafIyR08Uz1jTNM7EsexPgLXTuKO3U7H
	 9I5N0VhmSw3zQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A353808236;
	Sun,  6 Dec 2026 04:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net] rds: free zerocopy cookies when the socket is
 destroyed
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653200615.2482135.13304435609994477462.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:40:06 +0000
References: <20261130145025.123903-1-ngocthang2710.1999@gmail.com>
In-Reply-To: <20261130145025.123903-1-ngocthang2710.1999@gmail.com>
To: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 santosh.shilimkar@oracle.com, sowmini.varadhan@oracle.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-kernel@vger.kernel.org,
 syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 21:50:25 +0700 you wrote:
> rds_release() frees the zerocopy completion cookies still queued on the
> socket, but more can be queued after that. A cookie is only queued when
> the last reference to its message is dropped, and rds_send_drop_to()
> does not wait for references held elsewhere:
> 
>  - over loopback, the receiver's queue holds the message itself, so it
>    outlives the sender if the sender closes first;
> 
> [...]

Here is the summary with links:
  - [net] rds: free zerocopy cookies when the socket is destroyed
    https://git.kernel.org/netdev/net/c/43435bd91b77

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


