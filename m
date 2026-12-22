Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954540;
	b=a4Z+PVF2H7a2WaXLZCNE9HAW24GOrqRUJzugxJEqqYwNXcR7oUA4rdTez/qmmzEvrnbU
	 xefgrFj9DShQyFljnd1exhiK0VLMRWLwYkLBJyyG0jAk1AcrIi3YvcMH4pX1Yo/eGVQZf
	 it6sWBJPBTGN8/ZToT9VPgIzm4FZcexTMGkIi0TelrpuSm2jwbZsIa9jYDgK3xkbgnkoQ
	 7rmzNPwvxbXoaMF3YPuh9fY5E9g/sJavqM5yZVPjRbE8+SwBbCFkz5Icau+655BDuqWXZ
	 dxRT2Cf9HHjAym2i4alH/M9etGm6BYmrcMSZei3jj5ODCLKMYF7HIoRQ2GuSlgs6M5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F04hGE2cSo3lhOEYoq6lzbWq+rX3WVDOk7uNqOM+8uo=;
	b=NH0z1DnpBiWZfjmHt9ZLOtDpZmxznxCshwSCdCh/5cSCB3WrhT1OJG/8ZeAGiIJNdNH2
	 Lk4Wfhyqg91xT0nG8axuDIR53j9B+GGTgsI3kF+8nUglOqMsG896Ui3Fxn/jAMVfyLxG3
	 vueXfpKebnmU5ipOsln/ZzXTWOY1Csr7En3pm3l1dpC5+WD98MYv4rIYFX+LKS/spqFHg
	 D0YSPqEWm5QJU9v8BDy526ckzoQ95aH9J3EYdvQNh4FAl1AieFyPse7j7CWrHQqX+pYuc
	 PxCbRplBUZ6yNfLJQIonnPfvu9/LZMmZgPQJbVBnFjQfTS3SGGrUzwvZ68EZtQmErAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpnH7udB;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFE5606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 15:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpnH7udB
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7607efdb3so7492785ad.3
        for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 07:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797954538; x=1798559338; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F04hGE2cSo3lhOEYoq6lzbWq+rX3WVDOk7uNqOM+8uo=;
        b=KpnH7udBdmlr41Jw2mG5AXT7/Dy7ObdEtkYkBz3Fowu8Yn/eoz4chcm8aVvAN4MrYB
         o1zNB+jTeGQj1oOYMqMM6FSCgVMYf2GuhKUJCDSLHLuW/F/FU0pHRZyiiTTrWedNs3xr
         6rJjgZU8PNsRv0OxRxXmss3KsPCoCRVV3ywmPMxwLBirmT03Ce79FPh1zyytvptP21BK
         +txw+IYNhjgAgM2or9Oi9VouYGAlbwdaKJQxLKhKvI6uMbU15u45zVNRnj47aU8wx6Br
         rXEgP6FTaNNt4Bixeq2emhVs1IUYxSdaDb9lAYNoDH4RctNLk5GwtnSZx+x6qhteXQn+
         P75A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954538; x=1798559338;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F04hGE2cSo3lhOEYoq6lzbWq+rX3WVDOk7uNqOM+8uo=;
        b=LnOqNKRVqiTS/g4ByUoZRHtAdJ3tW+TAvz508DSldcubHn2OO/kqn88s7Xi6RmhE/6
         1XPEOFYu1aYn8pM683F2Kqx4dON9VabsZIjIbKCmNY39DJKBu6W5A6GKH7IvpAbAeBXw
         5cOT40YO8N99XHasDO+CVHoPG/QQd2zZq7z/il6FpO7+nos8JohMvnONF7LHVHtwfN3L
         AE0ryyGlUE9odI6yJsKEIjjUvALMoO3jPMVJjqZU/A/UAF8N73vhk9FX6y8KEKp7Y2db
         XZWZrJ5LIjSEaRsvtdaA7eDkCID9eLww2ejbnV78hZ1CyekH3qKO2gwwsGj/5Ds2ljJt
         YfZA==
X-Forwarded-Encrypted: i=1; AL+hErGq7z1I634Y0e7/io5GCKmwNkZ2ORb9k6rXSwVF4XRKp/7KjRQFWmGll/ZZJhpQpGmY9Xe2Ff6P4tIJ@vger.kernel.org
X-Gm-Message-State: AB4q+uF96sKFOE31c+m8jPRbFC8RY2pK5O5aJyAgSnHWUnaUt4b9Bni6
	mt+LzPYUtdAAGVCz0o1GVK4E1sANRPX4NMxnyNh/lhmkVIwxdkzmU1LEgQWDUtgXlS8=
X-Gm-Gg: AZFdTZdyAPblJ4+532Hzmm5pavAhBEB2F6nIcT5OozLCOtIz0Cp47WgJyA4DeSNyAAJ
	lpXrVOwu0UmJGW8xblrasJhmejUIrc4DTXoUODj0pYPRwQ+sXTHLozB55Y3DrDI4bt9QjejjdME
	XSdowhPl1LmAR0ire0Hrock2MzesKlEe+V9jSUKq0/DtVdQzz/VbMqF8dWRIKBoA2nF7G4mHqEm
	yq6XGF0DDgmy8mTrYbXxxT/shy/i5QNjfFYYfV+sgK6kosNJN9dQI5QLdIujYBfLhfjyxrl4ioB
	SdnIXZY6noMZvmeV2+/9nTVNIz/e9zUr/LG69W7zv4TcxFse2jwVd9JvWsL54WG/0tMcYaPlWfS
	RC0/xaNlMR9yZOoNTOk0Swtj0sq66ab/Zp+nEVgqgVKrKYZDUdK6QCGZztmFMBgByJjQsEpSHwt
	LIptmRngzR8QAmKhml4UyX8RNElGM9U4OizQWAtdwAHwsdq80bb1ke/UA+iihCMOG+vZ0ArlkS4
	8ZnR+H4p2J0lEOnXloDMy74w6R511uUhu9gZuTaGhAiQszL7N3fTs1XkOfwEm3fXQaGuZqyqSoe
	/gaXuwuKIxHFBp3UdJ5Ij6mOq0BI5dD+T4bXY4dFY/FSRJwULK/kL5isPxY0nIVT
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr24703785ad.4.1797954537821;
        Tue, 22 Dec 2026 07:48:57 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:52::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm71965275ad.5.2026.12.22.07.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:56 -0800 (PST)
Date: Tue, 22 Dec 2026 07:48:55 -0800
From: Joe Damato <joe@dama.to>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net/mlx4_core: remove unneeded local variable
 err
Message-ID: <ayqb598CmJwS+IUZ@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Lorenz Barta <lorenz.b.barta@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261222131815.49288-1-lorenz.b.barta@gmail.com>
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
In-Reply-To: <20261222131815.49288-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 02:18:15PM +0100, Lorenz Barta wrote:
> Remove the unnecessary local variable 'err' in
> mlx4_SET_MCAST_FLTR_wrapper() and mlx4_SET_VLAN_FLTR_wrapper() and
> return 0 directly, matching mlx4_DUMP_ETH_STATS_wrapper().
> 
> Found by Coccinelle (returnvar.cocci).
> 
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
> ---
>  drivers/net/ethernet/mellanox/mlx4/port.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
 
net-next is closed so you gotta resend when it reopens, but you can add:

Reviewed-by: Joe Damato <joe@dama.to>
