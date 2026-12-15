Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368254;
	b=ZG9bcmi3R33uIux04hOAGoQGuRix/S9i6+FGhev0Yox7qCkGbN8/h3Nse0EzH42hyFAX
	 SdIA2O1U3A23eBm5s/6k2lbyViRpPKV8i1T343wmBgfXcM3Na+UYwc8WpOGqIbLzA8+TL
	 KfHFKjSeA+DtBiMweSLS3703rOsHF2Uy3ojZnqx6EQvYBY7MLp58Wsol12CXllMkwrVc8
	 ofrwYBNEGLO6xVSBEl31yiGM1DPuPQ+/DyzavNbZL2OmiRK5nhx2SSOeMETXztwDCog9c
	 DTzYZGTwds9wqEOA6eTCtbsay5XX9WkKkNjCUKdmlh4YVVVr3z7ElqTHaNJJySbHZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U9CwEhHxE/gj15WFMkxFwal9yRzG907Y/vyywKG+oro=;
	b=BpKUcRowhidAUUjlEbUnR/hmZbGJ7qwji9/3wow9WbjPEZTcfX19S1fVW+6X/sw9Ybkj
	 KjS2oQ5wcMHa8Zov16A884NuAS22ZdHT6qbFapYtHzDcPk15LxhQTysOrL/AA/qtJizlJ
	 oZrBGcvYqI4Aa4ZgC/+6q6x79crL+yjxrO/z1LWk7Uhh+6cFeLr6/dDXf45qXeaYLvIET
	 nwl9B1mRDhsNUYQ87NLl2k9b9NkmpdN7zRs1RYmgODktRl5qX3RfxSJHa0BKPcFrkcVTl
	 k46AdREBQNMOpPIdgdLAz2mO1fS/w+9hCkpx6NVmDGf4xs0I1+ZWTWJoabYv+I3KF4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XKrCpXu2;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6668B606A691
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 20:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6668B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XKrCpXu2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so1954517eec.1
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 12:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797368252; x=1797973052; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U9CwEhHxE/gj15WFMkxFwal9yRzG907Y/vyywKG+oro=;
        b=XKrCpXu2k37UD4eE6kFIxqxVvcebKsRHHmZZ7NzNXbMGzmoLw1m800YYF+6LXri2bT
         rjEN+FFG/pTFecd/VqK/BaovNurntz9Fe0GBHmkyYBcGHn/R/F15L05WSkzeYzk1bKQq
         IHNjjKhOhpjTLflovKXIVHhZrL6yD+0wevg7d1QcgI3fSXrhLDzOkQvAW5rusyFcxLGy
         W82SXdWMGBpb0ZWFtjk0ZHgeZfviJ4Zb/YINW3J76Oq1Aq1cfzuE6sz5B+SXYvQmH8zF
         /YyP78ne6CfsneJKNecR/ZP/4Xuj/h5NdqjXuQ/9h0/RyeKMFxOUIF9PV+k9UlX/FFER
         4/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368252; x=1797973052;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9CwEhHxE/gj15WFMkxFwal9yRzG907Y/vyywKG+oro=;
        b=A99P1v1eTw21/P2RHDsL4pjhgjsir9Hgv32dDkLU8K+8ISNL9+WjtEUJ5jg8oSRuAn
         xUq0FGsu3tkZyPHBunUd4TOplzavWPZOMIv/mzcypMsj/35gf6BK1bQp+KcqjQlwuy3N
         s0CuPISS6rME3iDcvmbt0p/EjozZrYDBCPF6GzGXp8ndz9u+DUnM+JzE4kPrep8usLbG
         w2yiWGj21Yun/pkg2LuiIo18gRtrzLOojxJf/Dv1FEbeHnBXyO43Y5j4paQt2yY0ijE2
         BPx6f9wmsyJhXY1IAIzp/VWkQk/FHHaymferRg+wAhHMXhSz6Ca1Z8x3unxf2GxtoCS/
         eu3A==
X-Forwarded-Encrypted: i=1; AL+hErHv119vd372uR1vttCRMip0sUDD/ZtiEFgdnx0WNyGbiHd23fnXUDS3Pnvs5B08fVld1mWcJ3J26alo@vger.kernel.org
X-Gm-Message-State: AB4q+uHkxhWEJSi0jfDJEHBBFwuaPbR+cZRavfVrOKIxOGP/OTrxXyQv
	OQyoC4hG+5PKzsMLeL8lGk2/2Ki8nwGy4eUb8o1U6kp+1wqcDPzeBrEWh4YCrhzoy9M=
X-Gm-Gg: AZFdTZeOEkqq1ZV4ANxly7fSF1xCWq6UMpayeh+Sj5KOcvPFdnmGKhqLchRHjw967s+
	OqVVAbLTc5Hce3UUrZonxdp0UtMBmdXqDgCizmbWzc7wnefF7DkDacrBfEgYvNYV/04vrTLfHYV
	9GqKFmHknKGpaY8Bg8xshKPwECQvbjuwkgO+g7lf5dMu7Fb1PiB9x/McGFFFSjE5FoNBBtA69r0
	y92CucC8qxk9h27fnaQTG4iG0yPlHCw8xM2ETpgoxC/7Io2QOOKBg3o+uJ2MG0apV6IZio1Zx9m
	IC/AhKDYsgAhs0SZ3Hj0+2Y6A0Va8xJJHq5Yd3Jr2Pwc2lcc4/rCJwKtlBuShP339y4YHjMcqlJ
	mQOhl8dHRxdZJwQQ7GM6n1iyLq4//ssH3VZ2ZbQmabd/UiqLa3zZGoCoPvWpLYELmdX4+5AtPGq
	iwVRFDvigqaA0KpUq3eVWLPYYMhsm4xfRE5prBKTHpHnjTkFYPFq9GW4PT0FG4onJ9KXVCOu4qb
	zx7sT7IsO7PkO7mXFv5UWWEHICP4/BEcl0+P3wpgllodA+62EReTJAD+AJV7y9eQoGnEPAJA5vh
	ND1ggHJpmF/meklCk7Cmydm0vylC9ubvxERVe8wGvWiIjCW9882wwTW9
X-Received: by 2002:a05:7300:8189:b0:384:df31:69fd with SMTP id 5a478bee46e88-38a54399c55mr723281eec.14.1797368252147;
        Tue, 15 Dec 2026 12:57:32 -0800 (PST)
Received: from medusa.lab.kspace.sh ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1b78409a627sm6375948c88.1.2026.12.15.12.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:57:31 -0800 (PST)
Date: Tue, 15 Dec 2026 12:57:30 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: netdev-bot+sinfo@kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Message-ID: <20261215205730.GA3234-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
 <179736459440.3294.6343997183327428299@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179736459440.3294.6343997183327428299@kernel.org>

On Tue 2026-12-15 19:56:34 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

Tested on MCX631102AS-ADAT running firmware version 26.42.1000.
