Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592248;
	b=eyxebdXsRrO/FI9s3+B7GMROMdVUTcsfJlndr46BbRuF0lDgN85sj6R620irz4yr3Qse
	 iTwqfojUUR8QANBi4lc7RdqFCLEXyhKUkq+FsiFy9GZBDhe7Pj7AiN14UptNxslSH/hfS
	 YORxnKvji2q8LXvNq4/j4ar7aNbji9KLItnPDtD6YF7vAz4DAuiHGWLRVDLPadp2QWseL
	 CeahReNRJjESVr2V2aXi8SmE4Nt1DYJWPDIgZa6Pxcot/9jt/asi0Uk05iBjwH2IcqgPn
	 2WelB61wU3NLC6Gfa0s2rsCZ/4F0sLhXrVj1nQbqfkzYbhnksD8n4s80kuD0+HoO9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rHmKfg2mi/7YxRDh8C8rBXEj1bgsVUR9/sn54EeuJ2U=;
	b=RJdTj0wdibaRrKvFvkgx6wGawpJm4wMaQf48uR/jLeI7cM/AY6UsSHPQA1WiT8E0CZ1C
	 pk6d6/qCQuFxgUwmI1Nv2kp/hNVOMoiIr71BkJjTbCyHt1fv5Sm+pWkX0Pk/oxMDc9KB6
	 JpTA8tIaR7t7p6T6THtqEX30T3L+kXF1lZJrL8oV5s4HxtvWPzvmrtur0Ke+3SOtURQdQ
	 UaJTPT752zhZ1DQ20WLA6ZohcBahv2YIS9gi9Vtv0wfyU2XfP2eyROWAetd17y7ksAGt1
	 VLhg3Z5eJV8SdTlZlrOrYDV2UAVOeiFvptG3fnckdU5XsiGEVQ3QmT/Ki+Q2MN+pZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3NdKkeU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9959606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 11:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3NdKkeU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE761F000D9;
	Fri, 18 Dec 2026 11:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592248;
	bh=rHmKfg2mi/7YxRDh8C8rBXEj1bgsVUR9/sn54EeuJ2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F3NdKkeUsApGnQv65YImhXiIpqjIQfEJEO07zK5EKh4DYykB+pGFeY4U8BwuF05zH
	 udrBxvsWeQM92jl3nIdEEQlVEWOTJH6YPupiBdzmHQjdZKkje5MgAqR+HUu7M1NYPE
	 Yvzb5BZA4LqSC95tR1+V/tvvk+u/4BCbepKXByDAg2p91uRWvaAkC65ZfV8myP5M6n
	 gtN/rLLKe//m3qc314ARR8Hw3wTglxWvBo/bHnps4CweSgk/3Kbo+kTRUYEzClJSkR
	 luelDVLDOW3otQXtlTvqBDZTdR/Rv+AvycYJ2wypAof7us2DNJdiw+74v+qvgNvRp/
	 3z/6ROclsHIZw==
Message-ID: <sashiko-outbox-277415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5: Destroy the completion EQ if
 xa_store() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217111001.3839958-1-fuwh1120@163.com>
References: <20261217111001.3839958-1-fuwh1120@163.com>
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
Date: Fri, 18 Dec 2026 11:10:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/mlx5: Fixes tag cites e3e56775e913 instead of 273c697fdedc
--

commit 4e52f5cb840074ee803c0d9fbaa0e494eee7c423
Author: Wanhui Fu <fuwh1120@163.com>

> net/mlx5: Destroy the completion EQ if xa_store() fails
>
> If xa_store() fails, the completion EQ is not added to table->comp_eqs.
> Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
> firmware and leaking its buffer.
>
> Call destroy_unmap_eq() under a common destroy_eq label if either
> mlx5_eq_enable() or xa_store() fails.
>
> Found it by a self-developed static analysis tool and compile-test passed.
>
> Fixes: e3e56775e913 ("net/mlx5: Implement single completion EQ create/des=
troy methods")
> Reviewed-by: Shay Drori <shayd@nvidia.com>
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

[Severity: Low]
Should the Fixes tag cite 273c697fdedc ("net/mlx5: Use xarray to store and
manage completion EQs") instead?

That commit introduced the xa_store() failure path jumping to disable_eq
without calling destroy_unmap_eq().  Commit e3e56775e913 ("net/mlx5:
Implement single completion EQ create/destroy methods") only preserved
that error path when refactoring create_comp_eqs() into create_comp_eq():

  Fixes: 273c697fdedc ("net/mlx5: Use xarray to store and manage completion=
 EQs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217111001.3839=
958-1-fuwh1120@163.com?part=3D1
