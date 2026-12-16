Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410500;
	b=n4P38mHIMSI2cVwdBvmsSXDbDDThiUPn92TpaqV++SZ8DuWUtu4/vo9Uw0XCTiQDINv5
	 tuEuCWmRHZox6ZpIeiQ7CJFY9qOXPnBMn1tfwLhKP5UdXb5qpj4hkCcscCTDi1pplKW9q
	 tQJWNmRPBm2ukGKASt9ajaPw3qmPcIjoUIx7Izs/XeHy3J18eorJjnGLWZwKoszwtsPmQ
	 KVyG3VJXTDkGYGLd0H7FJYIcwxNyM2pdkuA/tynEiqqWxdbjzG0nAnqK9PIZI8OWevFxK
	 xin/Kg5NF1W6cjaACn3L9e8aEGql8UiiN/4jEto4by+up2Xy/lYDv7JZ9cXFXX2C8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0zrgdUzOlYUsBpVjCZG7SA7zqJ7zQR+j5pZyK2VzOSU=;
	b=SQMHwv05Y4Es4cfI8/kFfTojVlNQGE9brogJFVNBJp2cFg6mfZreUcMJaLbfih4sU55Y
	 J8oGCKtphw1NSX5doheIkm02zqyQjnAuGI9ag8q29n8dWVpD2MpuwcNiweqIMLbX2z2M9
	 5j+FiClKz295NwufxFuLjGyl+RJfd3nuF1uh7tRKMBA5uyg9nAAWiRvBk6JBzVz0GQRef
	 15ZeH+p2l94xF7pVk2lzT3n43jziQGLB+UGtVevxb0mB+myBtLdymAMic/Gc6c54X0XdQ
	 3aNzGbvBrV85+HIQ+oM3BKkheuN3529G4eFyCCRTYq+mPTIQD1J8lkLxCs4n4T7LjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANOOJJyb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE49606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANOOJJyb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82E61F00936;
	Wed, 16 Dec 2026 08:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410500;
	bh=0zrgdUzOlYUsBpVjCZG7SA7zqJ7zQR+j5pZyK2VzOSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ANOOJJybwpItJ1sSpvbHYx1Ta9QVRkYdB9H3/CbSt84MQ38Ts/emj7711MdpypvLR
	 p1B/uBMFiddef7A6nU879HzgVhViNYfj0GX+OMfMiXAoZ0rv+/2dfPbqKCeCCjp7bl
	 o37eEDDFzShMggdHd3Qth3RuWFPpIErBwUs1a/LZ6faKLMSTSB3iymcpxp2OkTUxf3
	 vrJACaObMdAiS3+u+r/BkVF38Le0dm/wcVAISJBH38XK0bEl5rNW01UGvGmuDpPkKD
	 Wex3DG+iGnp4seQIZDgL8658oYbiASgFOXYli3tsqjRYVXDVrtO4Rsx0gaNZQJnKb0
	 8aUPpICrY8OUA==
Message-ID: <sashiko-outbox-272534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/4] net/mlx5: Export mlx5_fc_local_get()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215084011.817099-4-tariqt@nvidia.com>
References: <20261215084011.817099-1-tariqt@nvidia.com>
 <20261215084011.817099-4-tariqt@nvidia.com>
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
Date: Wed, 16 Dec 2026 08:41:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5: mlx5_fc_local_get() exported without
  mlx5_fc_local_put()
--

commit fccba410daa4cf5c10829a2c529a24627e679171
Author: Akiva Goldberger <agoldberger@nvidia.com>

net/mlx5: Export mlx5_fc_local_get()

This commit exports mlx5_fc_local_get() so external modules can take an
extra reference on a local flow counter before deleting a rule on an
error path.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c b/driv=
ers/net/ethernet/mellanox/mlx5/core/fs_counters.c
> index fdbdcadef63ba..7e62fa83f3bb3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
> @@ -605,6 +605,7 @@ void mlx5_fc_local_get(struct mlx5_fc *counter)
> =20
>  	refcount_inc(&counter->fc_local_refcount);
>  }
> +EXPORT_SYMBOL(mlx5_fc_local_get);
> =20
>  void mlx5_fc_local_put(struct mlx5_fc *counter)
>  {

[Severity: Medium]
Should mlx5_fc_local_put() be exported alongside mlx5_fc_local_get()?

Leaving mlx5_fc_local_put() unexported forces external callers in
mlx5_ib to release their reference via mlx5_fc_local_destroy(), which
frees counter->bulk and counter unconditionally without checking
fc_local_refcount.

With hardware steering, a rule sharing an fte holds a reference via
mlx5_fc_get_hws_action().  If mlx5_cmd_hws_update_fte() fails during
mlx5_del_flow_rules(), restore_actions keeps saved_hws_fs_actions on
fte->fs_hws_rule while modify_fte() returns void.

Calling mlx5_fc_local_destroy() afterwards frees counter and
counter->bulk while the fte still references them, causing a
use-after-free on counter->bulk->hws_data.lock and a double free when
the fte is later torn down via mlx5_fc_put_hws_action().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084011.8170=
99-1-tariqt@nvidia.com?part=3D3
