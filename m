Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650304;
	b=3sgDCbCCvSr5O8URrvgL08FTXQ1XtyUFzFZk2z/ycX7F5WjYgIecjCBwK55Y8ad7dCuV
	 O+Q/NMaVm/qyKN1Mg2G92gj0jaAet3C6ibGXwoMXjcanrkByLFrM8ZuTCIzfWIr1LSx03
	 gLspfz97APvIeLuQXPWXraqNNuti7VVRGTlrp8AZ3Fw5y0RJWpIWA9eMhC5EIYD80arRR
	 7p//NND5/KarBZOmtKU/oQQ+DWAUNn6W3JKjawty1jZRSMK8LHoFSU7VpwCiwD7G2PD7S
	 ASh32ztzlLi9SgM5Kh5SnOJ6LGLovwh6ktiMMkYcRi5ImkgQfwmZlAx+cF4vLW1Nvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lH6RPKvP39gQ2hZslVwNzg7YkFpOiKIAaZq35bxlEok=;
	b=F7IgOxfp5Vt8pyvwJ1fprcgv+Je92f+CNB1tPYU/n8mCEwe4RdInP+qkOsOlOC4axvnK
	 B173vcOY/kKsKJKJkqrr1KfIRR26jvGMR8N2w5SOASMBsHHaegIF583YlfVb+KiqDoXgv
	 ygpEs1Ivc3hWiMlTDAYuAG8gfjvSH1kh2yRJRZfD9GWRXl07LLTvnOh4JoKHYuWbVxJpw
	 ED8BMlm5UKvif1goYxDSxGvOveK4DBIg8bVdFAO1iPaabSy+24UDCYh/RSTHH6yiAiydY
	 6p2PQMv+SfKOUD/qj3/OTnmcUetxXSeaIa0MPGKli7HoGuZhhG/e8tmE5KRh5w22gxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4bIS9wz;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF2E606A32D
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 03:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4bIS9wz
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1078727a91.1
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 19:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650303; x=1798255103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lH6RPKvP39gQ2hZslVwNzg7YkFpOiKIAaZq35bxlEok=;
        b=b4bIS9wzYYqjaH5qPAd9wqui4m5hQVr2TchC+mRJNrLo6Pc/RJzuPXsRGiusVQ/qFE
         8MfhhuPSrcAApHf8jJw0rTpjUUxNB1+feE9aFn0CgxfzgpPGrNVNSCoUBcCuflEfunb5
         6AWK1g/UbzfOpxiBGDch+0WcZf9J4tOeb3MLK+V8HMvb55JMslbhX2+xNgd8WadCIzTA
         yYmzlOFECJG7jsm9LDQYN98IITqhrkr1veP90pTbkUWb+usgQbUhvYDHK+CcMGxV4Ng0
         2DkKuyziA0gs1Akb7Gnffhnvzv8rpcBvBiTJpAOhDXsE2svKtf0YW8ql9c9v3Usc28x+
         AoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650303; x=1798255103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lH6RPKvP39gQ2hZslVwNzg7YkFpOiKIAaZq35bxlEok=;
        b=x7xhR77OTU/HSHZ0+kHjFwiujARdq5i0M+YrXvqJdC7HpYtzYGjlcRj5lUC7oQBi/0
         M3Qd0D4Ev2YKNsJFmQfUQs1JVMaVir9fkTrlEzVJknAx+0x8xt0YeiG7E34/sfkKbVvd
         DdHAl86SwjfXnUov1YixywCw6qUSR7WnD1/0Ea06//alFAquSnQGDX1oqnEgzby7Bear
         4i7TA8b6jKBuwjRsUhnTl+5fDgIj36akzUcNjKNiR4Jshyn1TSbMLuceWbMv5gf8gpfn
         OH58/i21tBGkonkbvtVs2xdvQkhbeOciJqOZkIbBkKrQremw9DROybeWLXTdx4BC03w0
         OevQ==
X-Forwarded-Encrypted: i=1; AL+hErEe1PJi+Ri6jWsxfJ+KQgAqRW4Rbu9eBBNlA8KxPvgiv4k0c43KTgKD80uUahzl6Ui/0c4J1ctsPTlf@vger.kernel.org
X-Gm-Message-State: AB4q+uFVJsJE6gxykzVIeBdDaeQFCB7JpK34yOJSaHrSAqFmkQA2Ch3f
	ugWemOvhzV5vp0mvr7f1M9/trTn51+peEzc3/COui9n7vhl56F94Hb2VIC0rzK4+
X-Gm-Gg: AZFdTZe0+oMNtMNSrnsTlaqvsLZfzspjixbZjJCjaA4pzJcF9NrBIa5e2Y/p5idm/5C
	eNTNoDbQixrEvLwrjIkF2VaJRRa/PUd5Q70BTAwKbqvRGi/FF3UPM4VFI8tcDrg8DF/godbfpG8
	RErVjRulO7syoRslcKdRlhHjYIccnudT/DtdSe5qWgAl3wDwhRySsRrQh4eyw+WUgGwBa+cGibT
	CKPS3bNWk1npdQ/BOHS/AFPdfKF3xUYvq5voERypI/HNfymkXq9SCap0lWLqI6Hq18A2O1AXsbC
	u6esh474TqkQCpLbz1eXH9QVgejtMSQvcjxKQtagYelmfCeMjEAx5T8jYsSRuroPzoF/OSgMGcs
	On62t/uxCdOFBDLH9yRuQ/ZHoylHfO1bHeuNGGK27a80jiGBckRp13kOGBhWTBcWUNww2D50mnh
	bj5IurD6+B1SqctR0ZZspHe9r+VzNN5d9tBMrAZtG5qHaILSQHq7Ik4rOeXyaZ/bfKXzTNLMQsV
	FTuR4wrb32OlBm/GecX3CDhYxsMpM1i7tBhiA/hSrMLCAeTTYWf0fDezRnB0fiiZZ+wwbnvXkDI
	e1GlIQ+FHxcUUBmfpx9VpzxlHsmRhBJtIQbs+yPgIGUIgp4NerStKSVMT0THC8mAtnVCWlERFeP
	gBlLVj4z+2WNvQNsX0qdOcOxy7mMPYBKqVNDCDHQRCCq12g==
X-Received: by 2002:a17:90b:3e89:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b9a65d624bmr1039866a91.40.1797650303019;
        Fri, 18 Dec 2026 19:18:23 -0800 (PST)
Received: from nichuang (125-227-38-127.hinet-ip.hinet.net. [125.227.38.127])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm191954b3a.52.2026.12.18.19.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:18:22 -0800 (PST)
Date: Sat, 19 Dec 2026 03:18:17 +0000
From: Nick Huang <sef1548@gmail.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com,
	mbloch@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shayd@nvidia.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5: Destroy the completion EQ if
 xa_store() fails
Message-ID: <ayX3eQ0Palywzg-3@nichuang>
References: <20261217111001.3839958-1-fuwh1120@163.com>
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
In-Reply-To: <20261217111001.3839958-1-fuwh1120@163.com>

On Thu, Dec 17, 2026 at 07:10:01PM +0800, Wanhui Fu wrote:
> If xa_store() fails, the completion EQ is not added to table->comp_eqs.
> Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
> firmware and leaking its buffer.
> 
> Call destroy_unmap_eq() under a common destroy_eq label if either
> mlx5_eq_enable() or xa_store() fails.
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: e3e56775e913 ("net/mlx5: Implement single completion EQ create/destroy methods")
> Reviewed-by: Shay Drori <shayd@nvidia.com>
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
> Changes in v2:
>  - Use the Fixes tag suggested by Shay Drori. Thanks, Shay!
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/eq.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> index d11ec263d53c..9a4cf27e3024 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> @@ -1025,10 +1025,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
>  	if (err)
>  		goto clean_eq;
>  	err = mlx5_eq_enable(dev, &eq->core, &eq->irq_nb);
> -	if (err) {
> -		destroy_unmap_eq(dev, &eq->core);
> -		goto clean_eq;
> -	}
> +	if (err)
> +		goto destroy_eq;
>  
>  	mlx5_core_dbg(dev, "allocated completion EQN %d\n", eq->core.eqn);
>  	err = xa_err(xa_store(&table->comp_eqs, vecidx, eq, GFP_KERNEL));
> @@ -1040,6 +1038,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
>  
>  disable_eq:
>  	mlx5_eq_disable(dev, &eq->core, &eq->irq_nb);
> +destroy_eq:
> +	destroy_unmap_eq(dev, &eq->core);
>  clean_eq:
>  	kfree(eq);
>  clean_irq:
> -- 
> 2.25.1
>

Looks good. The shared error path ensures that destroy_unmap_eq() is called when mlx5_eq_enable() fails.

Acked-by: Nick Huang <sef1548@gmail.com> 
