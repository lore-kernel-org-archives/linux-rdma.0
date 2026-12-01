Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146688;
	b=RgnaBGjEA9yePPQbEUiPsKRqPvEIvPOonj1fsh7eOqWHN4jj4RkWg/aYwO7syogfYNsx
	 /qLC/7fW0F6jQi6RzE5b9nXAUjHjI4WA3pGxS9gaBLq47eHEcv9l9WTejCVOiUAT7ZhWc
	 R3VOgDq273q0MXu0EeX31Nbv6ufwu+SOSYXN3KThWWaGmxbbbWu2dlxpTpN8vHcPIfb1w
	 7HVV8zdf8tUvAokvZMKESSn67Xs/MNn0weLMceAockjXes/UDpLzje+a/kDOO+8evcSrO
	 zCJihosCUcCvVGnWdhxfHqUDyL4h+zIsnMLHMtESroYdd+rptZqFxcNGWcuZB7C4PBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sU3THwXabV/sK5uejzKaQE06ZwTawv5Emcqixp3jIsA=;
	b=c1qv9ecdkHWHyXMiDg2+a14+lgTKOCgKGUIAf7/ubGh5yEWR6/hAS2okW5GBIZPWzPit
	 XVMl1SHLKJ7elqdNN2gkazl2FYTOSzlcQ+WW9zOgJTtB+CxTGFi4r4zVynU9esYyNqB94
	 XysqamCdr6xT1+4Fl74Rg8WkOvaCXqqftJ0tgKBtQ2Gl+5t6iTWXx51wzWgCcNmHlPyZB
	 GNogMtRbZIrIfWP/N/kOiIoGXdFNAbthZDjrhLk8+6uKJyD9DUu+EV/dWb7PoSKNWqUSl
	 Tntl0w+k9hprhHvNknWYhUe5Kk4jZWpMeKhU3/lGM4wOkudgUbZjh8SZKkRxbHQ3+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hrrVLD43;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED6A606A320
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 17:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED6A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hrrVLD43
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so71224815ad.0
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 09:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796146687; x=1796751487; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sU3THwXabV/sK5uejzKaQE06ZwTawv5Emcqixp3jIsA=;
        b=hrrVLD4341QluOt0Gy5GLE9aAT7r5JPnxT/KsOn4T9fcwK4CevHQknOGtvLfudUpyf
         ykF06lWXqkGTT0LZcbZo/JpVitIIaBj7ycjIWoPNRQdRFZxL/GpWb+rg1bhwqxSSte2g
         8g/M+BcGsO8MGHARlExi3s/gecBoqzFnflkIto1LripYywOlKRhKdvAnN8akqYQhBp7u
         s/HXWdZz1lqrm2zon0nH2BvqzRtLDGRNQXWaSXeiLiHjimLsokthEQVcW7x/QzKM9GTC
         KLgLVtinUXA+q8Gso5xTybDv0BgeS0gss6a/+AhZCRoXXyjeqaxIL3ovlENw/TC3D/15
         8B2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146687; x=1796751487;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sU3THwXabV/sK5uejzKaQE06ZwTawv5Emcqixp3jIsA=;
        b=WOmLcXICebWK7ewz2WXYGgQ0I4lUyrAvhLGW8hbLrS7DUqARjV1zowq8xeFKTkTLWw
         KAerTCOH6Fhk4Eqs2YOj+2dP0wE5orRDTlKqoEmoH4TEHHGwxiYMIxDAN9p2k9sfeaf7
         CIx3Ny+cIMayQapnyJIIKeXleaoiMx8UEa2w1Hp4FqKi5q37lL3j/8SpgbqSkAbBcsrs
         3mmgRY4MmRGmS+5cNumj+SsRVYg29J9FihiLx8b+XOsN1F0EJWsKDg7DURu0pzxVfH0r
         I8aE1FEurRqeGPhvQRMPjhdq7OJTS6pJBWBGhSWPAkF4PfezGsT3cEkhbX1CCJMVDuTy
         beRQ==
X-Forwarded-Encrypted: i=1; AL+hErF8DEz8FEbh2TsIQCHuQHWwEtHiemh+U6EQGxioffRJxfd8q9JReYBmh2P44q8fSuOZXWyViaXknxVO@vger.kernel.org
X-Gm-Message-State: APuU4Z+45Z75+KenCwvHBdxfxq93cakivlYLPwrZKPdgUK+r12HeC2Xn
	CPhYEJVOHQIHqrWhHDgGEWRh0nvYpvtl+9N0q2UGgfmQFO1Uxu+Ge381AH2K+1Bcrko=
X-Gm-Gg: AZFdTZfRqDGRzSnRIStYFNMPZjHg+FwK6kRWqyYX9y5j5fmXvnG3F0DMlNcX5sqba3U
	QBZsKfYVbcdqhhDNeCMt7cFNSDnqM8xruZwyoI6WNdQrtJ4fqn2sPTUgwMEMBLE2YeLlkQQbUv5
	+m26i9rSJVA6SQgDsTMwUearLG9v4SLOs1OvoGuZmEt7XD+THqi+MX8WjpWCuko8cP9wHHWUeev
	sfXempns+12wQneHmI7f5ysvc32PTl62C+Qn42Ob8MJVNPP/EO5dUTTc965EXdVEz2c6LyRFh/G
	+5Ly2QZdkh0esxGrMs+f6o+3xyY7meafKFbFUn77a1PzlJmHDDM0C2HyJx8GS9pNM4vZkeRs2gj
	tFuFSENlj77OyXp7kYNMpa7vmWQbbJ6gcG2HTt/0q61s/+l4AsMnKpKjhqrzR49sQ1b0ABiun7s
	fix/pRQs+VSQnb2JLbhzlXotR5FQoDUpcPuIQPhfs+M/o1BnC5pScN41G7yivirSb2vWmLfIHAG
	gAheSdhnoOvzy86GWJsa8Cl/fc+VKpTtuinXzdlOIH0oqDOCgKUznIJgpenmetPWjSS4eiEdTlg
	E4tWXAXsfIqycN7WepOeWXp0dv+qCE2wzlVW2QQXMQ==
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr334203555ad.50.1796146687397;
        Tue, 01 Dec 2026 09:38:07 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:47::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm30393805ad.36.2026.12.01.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:38:06 -0800 (PST)
Date: Tue, 1 Dec 2026 09:38:05 -0800
From: Joe Damato <joe@dama.to>
To: mdshahid03@gmail.com
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	matanb@mellanox.com, ogerlitz@mellanox.com,
	jackm@dev.mellanox.co.il, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
Message-ID: <aw8F/cP2NGbu0/pB@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, mdshahid03@gmail.com,
	tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	matanb@mellanox.com, ogerlitz@mellanox.com,
	jackm@dev.mellanox.co.il, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
References: <20261130031453.15554-1-mdshahid03@gmail.com>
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
In-Reply-To: <20261130031453.15554-1-mdshahid03@gmail.com>

On Mon, Nov 30, 2026 at 08:44:53AM +0530, mdshahid03@gmail.com wrote:
> From: Mohammad Shahid <mdshahid03@gmail.com>
> 
> Set err to -EINVAL when SRIOV_VALID_STATE() fails in the
> non-SYS_EQS path of mlx4_load_one()
> 
> Otherwise, mlx4_load_one() may return success even though
> SR-IOV initialization failed.
> 
> Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> ---
>  drivers/net/ethernet/mellanox/mlx4/main.c | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Joe Damato <joe@dama.to>
