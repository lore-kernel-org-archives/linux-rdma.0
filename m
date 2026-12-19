Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797651541;
	b=G8uwm7sVQIGOBQb2t9gJxce/ewm9PDXTj3v/mIDqyv9n02WK+zEkXFh/uHarrt47rCS2
	 KZ0u7px0L6PHc3q+Y/MQF7qcCDk1PswwxErYvqXQbusdOOXe6hqjMcugJ126dR9Z5Pgoe
	 mXn2iqgd7mzKWqSMk0fUiKjciG25xPxjLLXF1LNNjEskp7ek+g4pkYG54Uzl7KDCP+Eng
	 nIQsfNFJ6SjqYhRi+O/Y3Bs3v91Gwkus67CQMkipz6126HBo0KI8P2irgybAFSWbvQa/t
	 riRtRh2XyAPEvq9wtuZ1YCSUW8JewMMGxspaulZFmCqACod/JnKMvPLbtN4KDr0rl8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
	b=JWu6cbUazxOhal6c6+JyS6Uw/JHuoKFm1OeuJzJqMurm4hHPdqOGq52B3xhLwOZdNFe3
	 hTkdZ+aeSePujXnzbon1VSXU7jHFMl8XS+lIsZksTihI4xlOs8UjpuTfqYSNTNJU5s9Vw
	 8SBJorDZTxOwQFupFvQcPizI9bzYUvGypegjd+wd4hW28lv+V+wQD5udEfVwTo8ZR7v/x
	 YzmX64eUTxAFFHGNrs3i721vT4AOBfYSoeFWy+MbJNDVWKTO9kW+ZBkjlNzx7K8bOYbO9
	 RkK5Fux4qOcvn+gG25DNLm542e+BGOIrReDaPJObLw14nszbjvPLhI4zpXFryvU6EtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMNilarn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2000B606A331
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 03:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2000B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMNilarn
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8451a619da7so2016510a34.1
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 19:39:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797651540; cv=none;
        d=google.com; s=arc-20260327;
        b=eCKvyqFlE9p83ifszAFc1q1jlm22yykNHe514EefBQ8iu/OZnO/rIhswf31zMkLC8f
         aOgbbd5xaSms7VaffVgxG0esaffrwBBOhQ1x1tr6i2pChN3xAwWGj9xIVq+mxRj4I+ep
         hxF+rEcQnzZAsXo1qcWvL0kAdBQWA+wiUeoQtYbpxb5HEoPDkfLcpSKTmRz3qblTfd/u
         hv+pnRpottXpu68PfBeXeKZNpKW613YOLAzpZtXTLM2zV/fEEDeefnZrpPh7gGRQ9gWu
         pkyqeZ3TgkL0r0Ixuyu8TSfBJSXzSxjoIT987P2V/xmoTG2UW3wxC/HtZbVBcXv3bHeQ
         SyNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        fh=1f6vEe6hVUpd4WLi+sNtWSvfN7UeNzC5jWo+bl2Wtiw=;
        b=En7fvEc6lhZ9Ocnq+CyhndM3ldWBGPFjZgATDzyKR/TjNOWTkX3lQbR1442YPdvX9a
         vu/VdKk4YKkw+TGK4YJtKLBUgkjb82b5ETu1UydlXP0RZ6GaBPqf8JU8o3UF5+Ln42FG
         PP5rFuNBCO0TvMWbtputG9tb9a3o3SUY4snv/JO/FPL1X2hgZOPJC95EM3anOt+06kb/
         QPFsPj97vfGX98/dPTehWvBBcbSS7cWai1f4yZdKZj/N/GL6QnzCxQ1Hawvtla/Tp62O
         eu3S/OMhgEQ6IBImVzdjSiPIetqG13uAFWH2FkhwAI6OFCUj0qRg9l3u8VgYgNEBFDYk
         c1pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651540; x=1798256340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        b=JMNilarnyLRDXNeRLEFP4ivrPrp/mFODdSWYYJGQzRKAaUr0yzgM6ASSa3gOJbZ8HK
         Zi2REWEKrnP8QZkLBQciJYTbL6p8vaAyvgNY6OBBMxyZuOfD+7tVXUwV0kyNhwZAo+5e
         mO1smxhlNAUJMyuMQKqzulRPvzJxUkB3xZy6mInrme6MFrHKAN9pzI40afjDrFrue4F3
         BN60XY+dD505uMu6pzr5Lr+BiXb54a0GTGOFrSfM0Mg9OCQuVSp1G4fSKcemTV2Uy7TM
         vjo9qeImjMNHe2d7X65/cG8lS9tKEosEeacuzF4JMZ4Rq7UxDnJ3EB0JjSxYY8pkjf1G
         9BvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651540; x=1798256340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        b=P9/FKVhcnbUdafjInWav6PBcdBd+J13n//b5PS2Gy9PL8nfDsYvH8fAZvksrIAbZci
         BAc9sbMTcGNQczrqhsPUj4PV/41scw2V93xhNcA+CzV6+WxD3VMfZ4rohExbZYElChzF
         ape/qmKb+8Bs4cDdKSXcGQdyTL47k/H23mFZ0ZCoBcqOXmncqJE0vHtbvxH3CalrAy2i
         dUb4jVSnLtvGu4TTPiScJ4vYzkBZqZIupBHa7Nt3+B9tfjAVaAr2nNGUp9rNV8a7o4gF
         cG3wZcbxQMcvlP0vK3rGA5Lz7Q8p5UelCNctHTLnMydFUsmrJ9vkapvwZLOLN6C16+yR
         /qjA==
X-Forwarded-Encrypted: i=1; AL+hErHbssQ51Y/uRnkEpwwBTSmr6Pfkm8RIGy2kZfyQzJfj3To2IfNmpqF2COUuuybDKk3z+6pLPhJIK1do@vger.kernel.org
X-Gm-Message-State: AB4q+uEgUbwvWt+6Mea/kTsCxHw48hW8DqVrud1GXHmirQOPYXG+g/oz
	f5eSIfQz8IU0a0DPl3K3KJLPWCt75XstMk6rLrU+T9DgHyur0eod147srmd9vDZYnivnJSbke/C
	bLXscd6InHbnIo6RjCEffH7Kw/AYZr0I=
X-Gm-Gg: AZFdTZf/ROwUqnRDXGBYuHPwV9m8AjJTPpRFLbe1FYRvSpz1qoJfnV2OW0bLQ9VPvNC
	EShCttQOhq2w08qNJzKDUbQKKYHhxBa1POxMDsL45UlYFnjE7o5zNbbysgxMeJvZrix2jXaIv2E
	kpeJ0xZSqxUvVkOu8lGlOLyp8U4ptOc5xpSrAmYugMUbtzysg78gP8+fGqvHLPse94v6HEvIYAZ
	p761bDlZvCzgjQ6+hEXlIhFVKhTPVrjK15jobh6gxERyjAUFMT5WrV/WIEISihIuLMbC0rdeNoW
	rQTDzCzrmpjhgnRWBzj1LgOdpLR2hvwi7LP1QAVT8tHYRBZvWG3VEdx20bxlo0iMHXerZcKco8z
	SWzcg8MN9VBEQWgMwXZN/tYzZ8H4IG31psLLJa0Oxl+V4o0+aouT6dl+TUSqjcIcNaWOuOLNPLM
	W6Cwf24Vr+rIjN3kPxtH4H/4wsh6Ipo6+gnNsVL98CQvde+uhc30vgUihU4XYTtLJEBNvu02pL
X-Received: by 2002:a05:6820:1395:b0:71a:f390:ae50 with SMTP id
 006d021491bc7-72ecd8aed91mr256482eaf.84.1797651539949; Fri, 18 Dec 2026
 19:38:59 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218094821.965419-1-bjorn@kernel.org>
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 19 Dec 2026 11:38:22 +0800
X-Gm-Features: Aa3M54ptYFyhDgOqbiGYh0cF1D9EqBP3fQ1njilowjezmgT6LPhloHfL4IThmzg
Message-ID: <CAL+tcoAyfMAmCjQOO88FQuYXFuAuxrjj2foBe9dODp=h80hbag@mail.gmail.com>
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, 
	Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Stanislav Fomichev <sdf@fomichev.me>, Dragos Tatulea <dtatulea@nvidia.com>, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:48=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:
>
> mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
> the memory type. On an AF_XDP zero-copy queue, xdp->data points into
> the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
> uses the page, but with CONFIG_DEBUG_VIRTUAL=3Dy on x86-64, the
> translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
> program that returns XDP_TX on a zero-copy queue triggers it in NAPI
> context.
>
> Sashiko, an AI code review agent, found this while reviewing a similar
> AF_XDP fix. The AF_XDP selftests have no XDP_TX case, so netdev CI
> does not hit it.
>
> Look up the page only on the page_pool path, its only user.
>
> Fixes: bfc63c979690 ("net/mlx5e: Remove redundant page argument in mlx5e_=
xmit_xdp_buff()")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
> Sashiko report:
> https://lore.kernel.org/netdev/179754629455.3147.9179560257079764002@kern=
el.org/

Thanks for the fix.

It would be better to put the above link in the commit message with
"Closes: ". No need to respin for this, I think.

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
