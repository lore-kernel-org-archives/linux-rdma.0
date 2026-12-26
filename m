Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320591;
	b=GTYKuMHCNIkC0K1Y0RffSL/ib9SQOtgkWNnhNmWAYvDVyvj3Z9EwK/eIzgPlhExTr+AS
	 gBF+CCmSv6KlkGqkQx+UAISV520og1YXEvGghwHOM1AsBiidERGLpFixkfy0NZhRnxHQo
	 NgmJ4PFZ6jQveA7eagXDcO6mXmhn6RSeZDdx2B9GRBLt9pFFXgkQo2mmVnsejFPCcndyr
	 PfK4K/5DzgVeW+0jCh5jXqVvpmAoJW3M3+LJb/E1CYR4LzvhubI4DDItbnwyh30aPPuAG
	 qccodO+5mVrAuusLAbPFYI9MSy9tO7sC2KEe6PLe5TP8YjKPVjl21aVROlSP96FYT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AGQpC+E8PYXbJhipBah/sY9ABheEt/mK2WsWFmhsSX0=;
	b=ikRhwP8tiCIt8UpHqOaYkIFJahD4KNrIkhjuMf/tjx3jkgQHGrzTrPdGcp8n8AnV/zbK
	 b7OJWAVTxM2Hc4syj1jIVWSVkoMWrK9MVKqYm5Bfugnp90P5NGSM0Gla3ZijXU2XQGbOj
	 dquDIH0QwfsPvo/3Kq05xH1E0fhJ3iC7TfMogtppvgOgqCxaI43ekUadAqTV+9iyoHjH0
	 XqnYQn2iixsn+ihgeBujK/K0Rb7Y4X0oN418QXxUJ8/J0zLRxql0xPWQJlTo5xx6oFUAn
	 r9GP7jaBKFy8SaqYq2jGWevvYFEcx7i4viqyzKJ6bi9ZiyMIUsD2q4fdT+MWyYCnlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKBtLWIL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7080606A31F
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 21:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7080606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKBtLWIL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d1f92f073so1609346eec.1
        for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 13:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320590; x=1798925390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGQpC+E8PYXbJhipBah/sY9ABheEt/mK2WsWFmhsSX0=;
        b=NKBtLWILXeDp1BNFM1vrORoOBhxF/cXygD2Umno6gdg9+bkIOR5EcuuA0ovMwHWpdl
         /2fFxT+WEOcWQsz7LIbzYO1mw8fCLwSmp1tTUw4UydqjyX4U6lRzwT9cUxsFCgzp54D4
         e+K3i0ODmHni9PWQc1QvVMSSW5cUueew0zfH0/eazhmEq/+gDkMRkGAufdbs4dLWtdPv
         LZvUZPa01D1vG+CDHqcmsaL06yF2ga62yEnXIz+Nqap5Rk2yy8ZRVVQ9xcQ/IDT9fkm9
         U7FwqP6ZezOAssLsbbsHA4MtbNEdyUMLxmfpEJUj4iU/TcUame7cLypdISRsvFCmJ2YT
         xYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320590; x=1798925390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGQpC+E8PYXbJhipBah/sY9ABheEt/mK2WsWFmhsSX0=;
        b=dDXK55H2Kvp2KinXw9W57AciqZtIswk/pcKcRIky9hD17cG9EKxD4z8OTSDjBVXhqK
         b69Rm1f5hPSVol4HOikrM0Qz8dkcUs+37wkNLWBY3z6urZMTB9yo/hdxD54ONnUaoPvb
         OH/XUIw3I6JKbb4xovMsTAp7LGwDVfa/70StsGV7krzVWjRvkQCCoY8utPFKYrspdYPr
         rL1Ig9uftOkumF29tR3HLSRz2/fM5d156SVLbfYezlZ9u3TWoN928mSpH+1eoM8jUj2M
         ciem4PyxZGwaQzeSObiYLr9S471suGM4IRisnS1Ktj+yi0QvvRANxGlcgudFfJAvHtEH
         L2mg==
X-Forwarded-Encrypted: i=1; AL+hErFMlICRsXsHfqif0OgL/HcgB4e4scblafUGOWzmP3Af5KCDC5B/7uCA92F6t4aIl105YLb0naHlUjRu@vger.kernel.org
X-Gm-Message-State: AB4q+uF3MwZYcAzoGCVbmo7nIoRjoabpcyR7NB+PVakBHhGb5Wwiedwt
	W/6+LY34bcjEHgaJaKqQxQwr2hvbLjB/2m4XBiCBjzW++ZrzrjCPCsbZ
X-Gm-Gg: AZFdTZcfg8AFa0EgALdfqSLBQdcDrIeCVASjjbLILOupRCyu08bF+Nz3ODZXXNoJed4
	JeRxgT9LzhbWXXv0zW2VxG3Us5X9Mn9Kcfum9Pj/+o6fTtD3eB4XgLRMwLlPXAm6JKZHTMbS4jK
	1C2zMFuPFkkZNJ97Qlv7L9F2+OjrbtYCxzmRHrjLY5u/Ihp6xFQJT/hBY5IGQDA2kmDhUIe1ZRr
	r2Xox9s+Ce5GIyi2UGbkOeErcI+COtHqAsuudSz/vBv/lfHhEu7MadP2rSgX5g1bf4qwMswU8AA
	88iwfyIYsWNuxpMoGMzwwrGkGIMCujHDUYlwNHz+KbKK08UqgbvqNS4lqyHq634E95a9CuNFVhb
	JexFI7DcwKUbZ/VqnUys/yq5upp8MhNTr2ayeV2vZRytgREAwHTXUYjzLI+pE+kc9Vj408p70sV
	BJ9uuwEbYj92XeXjVF8oRSIlOrdRFEP6fLE7tlhbFFCALe1gAfWlcUCS2DZLWw16StH13T4k39R
	UyThnlg3zcz3LpvXyCFTnIU7i+KH/D89GyQhfWNX/CxQItnOveyQ4IZtoLtNfP2ol54d+RZURRl
	Yew85geAFowMyciTEIq8uusUUlu2brHS5yASCbj+yASq+/ToCHDFbBEBFKkBEfS/MkPN5kqLRpf
	Qf97kYoDowKwtwXTgClgAwmDxsDs4YiI4t1nf28FJh61fpw9q32Jio5YcXcqN4rUbv6rSYjchoK
	P4Z5LZ/gk9ryFBuMKBO387Ff8=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr17966343eec.4.1798320589814;
        Sat, 26 Dec 2026 13:29:49 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28440307eec.20.2026.12.26.13.29.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:29:49 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Skip zero-length SGEs in transmit work requests
Date: Sat, 26 Dec 2026 13:29:46 -0800
Message-Id: <20261226212946.80462-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261223112720.GE119829@unreal>
References: <20261222044323.48920-1-evanfengff@gmail.com> <20261223112720.GE119829@unreal>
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

On Wed, Dec 23, 2026 at 01:27:20PM +0200, Leon Romanovsky wrote:
> On Mon, Dec 21, 2026 at 08:43:22PM -0800, Yifan Feng wrote:
> > siw_check_sgl_tx() leaves a zero-length SGE without a memory
> > reference, but siw_tx_hdt() still walks it and dereferences the
> > NULL pointer.
>
> IMHO, these zero-length SGEs should not be in the SGL in the first place.
> Why do we need them?

siw does not need them. They come from the application, and with this
patch they are removed before the transmit code walks the list.

For a user QP the kernel cannot keep them out earlier. The send queue
is mapped into the process (vmalloc_user() in siw_create_qp()), the
process writes the SQEs there itself, and siw_post_send() takes no
work request for such a QP. siw_check_sgl_tx() is the first place
where the kernel reads the SGEs, and that is where the patch drops
them.

I dropped them instead of failing the request because siw already
skips an empty SGE in siw_proc_send() and in siw_copy_inline_sgl(),
and mlx5_ib_post_send() skips them as well.

I can add this to the commit message in a v2 if that helps.

Thanks,
Yifan
