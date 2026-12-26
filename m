Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283640;
	b=Jgi44SbeHB35yyBnF/KbGZdl7UgbgiECwLdhTXHcATv8VtLaf+3BncmTh2bmvTeYVF3n
	 I9LSFGiYDnzNKUJWRIf0DT+LZaBUr6xB994F1QWCcVwBDRXSXXft0K2dwiL4GjA3vWvH3
	 Sus13dA3hX8fu+6OBWJV8m7J2ovmGu6vqOmx22QuzE7jVAmwpukDQdpDUitP7nDEe++9g
	 SqQd5aqw8afP3AtDfKoJjV9xjBOSRUAGNR1c6kUp4XBIoGvjg2sxCN2SjzthFYyqkCoT0
	 cSb3PIhhb7qqpVfCge8va/rOpR4tcQ1V9oilqlDDTKroVe+nE1xxPpHWkAT76VohbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SRMnCF+GjBaOnSThmZU9IW6NeN8+pKfQtlfFrf1l4wE=;
	b=BW/LiHrF+eUePcCmfReo8pxeoOje+za0unDjTtkWvMNeO1ygNGkqhCWh8tLr7ywaPY8b
	 +kkCaXswtQ1xVOHa7D4TjwaVSNZaraqK1tK+TBFETBYeb01n87Blicwem9eZ/PWnzS1TL
	 DnyPk0Zrnje89ZGQiPqjPNSI0Tw5zX6kS6zpWC7y9fTvNlA5uZ3ayDqb3/DpwQA7IiGfc
	 YRRQcv8+HOLqxBClZ1ccbAtKf7VnPSyBcr4hEwlgXptgB0w7DqZsDcJaqMG4M7ZXhR9OH
	 PF93rFWkOBlRd8sm7XmKX/vu5PkNUvfuu5GTcxqJe1ce9KOSCxRDQ4d/g8MWNi1176Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nnKMv/kF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C32606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 11:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnKMv/kF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687D21F000D9;
	Sat, 26 Dec 2026 11:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798283639;
	bh=SRMnCF+GjBaOnSThmZU9IW6NeN8+pKfQtlfFrf1l4wE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nnKMv/kFKWc1YPhmqNWpBAt9epXJ1sJ4fhny60DSSmw+h7T+75moRcrcGwkL9VLM4
	 CXt4fewlMk3D5xuHvm7uU8emmHkqQNZs4wtAhwh5W6rPIoQDbmR5xS/CwdfNSi18EJ
	 c9gTPZzhcOF6JuLT/0VYSwXNiNxhRrB5LB0FzSaR0zBo2+vGv55Jr/Al0DhWXbHRy5
	 a0gn70Rbl0jf3392POCZUFU1g86lmypL1H2YTIGVSdRlUqwzi46Ixmog1QuoqPME2C
	 ufvwXhObRJNPR/mV9KdEt1ViH7D/mjJU6oBqgDyvwRqW3P9stj7YIRMdO4jN/Zz4NQ
	 fdZ72Qi/3KChQ==
Message-ID: <sashiko-outbox-288838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/mad: Wait for the CQ work before destroying the
 MAD QPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261226110243.3948476-1-zhangjiayi1014@gmail.com>
References: <20261226110243.3948476-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:13:58 +0000

> When an RDMA device is removed, ib_mad_port_close() can free the MAD QPs
> while a receive handler is still running. The handler then posts a
> receive buffer on the freed QP:
>=20
>   CQ work                         ib_mad_port_close()
>   -------                         -------------------
>   ib_mad_recv_done()
>     agent_send_response()
>                                   list_del_init(&port_priv->port_list)
>                                   destroy_mad_qp()
>     ib_mad_post_receive_mads()
>       ib_post_recv()
>                                   ib_free_cq()
>                                     cancel_work_sync(&cq->work)
>=20
> [ ... ]
> Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Ddc85416c4f95590b306a
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226110243.3948=
476-1-zhangjiayi1014@gmail.com?part=3D1
