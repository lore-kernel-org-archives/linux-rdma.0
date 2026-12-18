Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591633;
	b=K83IasIZd0LtSFFJ4rQlCPEZlid+EIBJEAsFCJiD3dv2vM7vvXrjQplKr6KdUC+TWxTx
	 Fh4YBpembFtpPD0RzM4VeozuIS6nZQoTxeEWv6OelOULx+r2h54BOzR4HY9HbEyoHSQvI
	 T4EGm0EdqZUHWelxbFm2acr5gkNnCwK6hh8DgGCz3l+8m6uYCdChnunipEtikq5qWIdSM
	 00GMK9UQ6vChkafGFeOno3qd+A9Utxw8fTSJ65kJCm4dFmCp5cgNZTde9cviQ6WPprCYm
	 XxyS6CGZPjUGhErJTJ7V3pEMK/kq3TwypU96IjEzDarFSjnJ+LaFV2v+qepIISAs1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qwD1y1ui/yTxMSTsZtkCEQQN7C9Icv72pKVtCcuzgx0=;
	b=JhTCZgvzlWECzs3nbKmwG/b4A+yNBWY2YrBImqqLTr75beIXS4Pb40orKt0zB1OZ/HxK
	 X7+dDzAHxRMQo04XR+reVgKbGnEtPw85FPSBtQ0XK+V4xrlhKLqCnPdYolyd57abz7TQf
	 v10NjmO556jBEOzcX/eiA2vGAM8eG7a03JIpfQeSZeDnDjqK9h+mV/kNL5rrr5DhUqJxl
	 y6oJ+4RcPKfsqGKqw8kqF0BTO0ZQBdXMo+5oa2lMU+E+GRi04w05XG4IKDpE1/Moz9O4W
	 +bSCJC+/6LXa/GPNZeV/qCREc+gUAsPhq6AaexhIuNwWufitcrGad/JXTGBenqjbAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrTVZ1C0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF6A606A336
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 11:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrTVZ1C0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FAFB1F000D9;
	Fri, 18 Dec 2026 11:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591633;
	bh=qwD1y1ui/yTxMSTsZtkCEQQN7C9Icv72pKVtCcuzgx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SrTVZ1C0rDhpZPtCjlZaQX/2ZJ/9hGG3NuItLB43RPiflRnk4xCRZ/C0Z6FpU1Kb3
	 cb/UDUHRbwhPxe8/Bn7oqqjpRAnq91XffH80nDJqEc/ucBkeQM4z7qZVjhr2IzPO3/
	 8mazjof/O82HR2B+m3K+qvcgDh9YgOvZaMel8a0tLz6bfACafTvBD0CfWda25MA2F0
	 tDKI9HDhDtvjihQWxsfLFKk+XbDrRIPInDw0zaAe4h7wahanz/3ac5QOBYRUcG9vLB
	 ntAYVBGauy+KZhJR2nkKf0rzmdedJjxUTC7r4SsEX7zYIW+Ql2IfUtyEWGf4p/vO0j
	 MNhFojtorITfQ==
Message-ID: <sashiko-outbox-277392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 0/2] net/mlx5e: TC, Fix CT cleanup for NIC flows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217105932.3833168-1-fuwh1120@163.com>
References: <20261217105932.3833168-1-fuwh1120@163.com>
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
Date: Fri, 18 Dec 2026 11:00:32 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/mlx5e: TC, Use the NIC CT context when deleting..."): 2
  potential issues (2 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217105932.3833=
168-1-fuwh1120@163.com
