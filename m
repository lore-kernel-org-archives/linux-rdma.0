Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948784;
	b=QxH6PITR/jwjTcbW9JB1a7wzx3aDUuNOlwLd28895sCv5IRIm9r+guwEMxIY+ZMnnCMt
	 tAxAPyFa2kxD3y6k2nj3fAh/wc7fF93t+jLpom+G59RcK3MNnNMxFfU2BhjRo0oaV5VOw
	 IBnTUgAYFnYnLwpe4lQL9SfEpbaQVmwsCwLbLSgyAirYrujSg9Ch6wlDdTQ6CcZZveWBQ
	 Cw6v818UJZiDs7UX5NGmguPZYqKB2r95Mc/6mIUobDMM0ovmwq9n7ea3SSSEHPZy+PVps
	 N6Y6QcXhhFvtNy6nwMpw3sipttW7sHFgvXoEJztBFPYcBCOkTjrnZ+FA00s2nOKwliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948784;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z/wuqe++BYo7MBXuWwlIV61WFRGetNooMO9zyE75718=;
	b=UP1MiXOM0u5WqqZK1E3wrCwNwaJ5dO7WYHBcmai0R2lSLVwQg5IxgdLj3o0C0X/w1fRC
	 3YdoKbfIbpK3xaEcclRA706CXuE9DEiPoEirdVhENJolAnzHChEBpU/OqSzl6dDc6ud9e
	 tDeLdPQGmTS90zXqfWh3uAgHTCBp4KLhg65HftuP5hpFJ1z6LMpdO+/dTbhhh0y1U2+z9
	 uWQPuaYMzBCjxvuKf5xv/7rWmGqjTt8hLDaWDbUupckQ/zpZQz0ZNooLhdan8bFxVpi8y
	 kjBiFfGczzsDBys4Iq6vAUYjRu3wyotOgF2KXUkowhKdBQLUTl66ruIJite5QW9FfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=DZiflGN4;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BF16606A31A;
	Tue, 22 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=DZiflGN4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=DZiflGN4RYjCRgxrMKkOlSdDPTmTKxutfeqI0fQHkytSr2VcIbr+TVF2s+l2Ff8GP4s9pggI0Mayw
	 2OuM+/03ICUGILz7gfDzk8De/ztNvWkv1FAjjzdctGk7vb8CdPnvs5foN0hDukZ7/wxD0y5y6q8MTl
	 Uzktb/6QJNDE/tlg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b2a8566288-e8dbd;
	Tue, 22 Dec 2026 22:12:58 +0800 (CST)
X-RM-TRANSID:2ee86b2a8566288-e8dbd
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.210] (unknown[223.64.114.121])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b2a8567b1f-184f8;
	Tue, 22 Dec 2026 22:12:58 +0800 (CST)
X-RM-TRANSID:2ee46b2a8567b1f-184f8
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cratiu@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 yana06070@163.com
Subject: Re: [PATCH net] net/mlx5e: Fix check of Socket Direct queue counters
 in ethtool stats
In-Reply-To: <20261221100559.3191430-1-tariqt@nvidia.com>
References: <20261221100559.3191430-1-tariqt@nvidia.com>
Date: Tue, 22 Dec 2026 22:12:56 +0800
Message-ID: <20261222141256.42830c7a990ae021.reply@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tariq,

> -		if (priv->q_counter[i++])
> +		if (priv->q_counter[i])

Ran the qcnt callbacks in a small userspace harness with the firmware
commands mocked. With the secondary PF's queue counter and the drop
RQ counter allocated, but no primary PF counter, the old code only
reported rx_if_down_packets (47). With your patch I got both
rx_out_of_buffer (23) and rx_if_down_packets (47).

Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>

Thanks,
Xia Yan


