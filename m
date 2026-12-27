Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356787;
	b=qjf00uSareDCLsK2FdpzPs5Pfu76XdW2LB5YqbMMysz8lTLInBEVQo+W2GF9p1gG6rvh
	 sC1oiAMckasBglk+P5jv9NNnFG31pDevgk77nPwTyZYcVarvGi1Qsf+FUaT0pFy5hyKjQ
	 Yyd1gRsP/nronKBT1FWHZrhudGrdFxTYWszzduuCXgnrWnOOO/uUtpJt3ZGSLEvEbzKyl
	 UnSOYxRrA1XgqEBOAKGJfIPrzlWtOkh+reAp0KlVjKQC0/p+orDPWa4yEZNb2HOtSXpt7
	 OwKaizUBcCv4R4vPPPckeEVGO94jyXcC9rTID1SMhu7tM8jLdfY/8izZ6/MVoMeqDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356787;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i2DKEAofK59+YoWETThSO1hpBZUOhpdAKqcNHY5nIvk=;
	b=NMspTtwMLQdqp9qEkKRIiB6/nA9slq1LFuHciOSTmf0DeJ02XDTckB6HapdBnKB5rQ30
	 maYREH7IFfK6XCrETT4UC2UShUjBTkjyNqh3U1t88duvqcWnRkv/UsKaYHi5oKe1lBTK6
	 RE6UxN9eyJEtntBCaFGpi0SePo5k99HYqcdmKRqvw/POCFZqmg90EAoAqrh1KUxH3cnDW
	 jyivhU3RnjS5co84k4rJcw4AFceYV0tKxQLkuPdRq0tfD3VCnaMIef3q6mzVxXkeJHNhU
	 VZw0gyvA6WqEDQjrgX2RzIKJWRW7zzDAYHBlS0kuQCXJdDFMU2pXdkBqr/dnGcRHPQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=hiZxlim5;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F382F606A31A;
	Sun, 27 Dec 2026 07:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F382F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=hiZxlim5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356783; x=1798615983;
	bh=i2DKEAofK59+YoWETThSO1hpBZUOhpdAKqcNHY5nIvk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hiZxlim5z1JSfwkI2I1gOiQ33OBA+dXfQVLUrtINPCXtUh4jBa7lQ1PnMNT9GEWYL
	 Ycl4ijQa1lLRbzbAvMigTDBcg2tZUBgDetuEyJSCWHnFVdAE9RU9f2zJ2u7AruSTV+
	 0LTDEn3nUofuzQDk3Ozu7EI5pGuqiHGe1eLfmeZ8os66KXHkVNduQyM1s5rk7umA3m
	 uO7L9uoV0yuAIxsSWPnnggYScO0wfCTbJnhqqkgU4XuRVTWSYJ42VXnvTPN119hJHe
	 jklRhXFiHm5eh++4MEsKrXywmqeqxLaVByeCuysLIcnXBvhrvRPL5+TZ7u3Au+SLU7
	 xrUCDYAFRdZtQ==
Date: Sun, 27 Dec 2026 07:32:59 +0000
To: netdev@vger.kernel.org, linux-rdma@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] net/mlx5: Serialize final devcom component put with lookup
Message-ID: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 84b6141f3870e3067ae2dabaab7d90d97fcf400d
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A devcom component can reach a zero reference count before its release
callback takes comp_list_lock and removes it from the global list.
Registration can find that component in the meantime and increment its
zero reference count. The release callback can subsequently free an
object that the new registration is using.

Use kref_put_mutex() for both component put sites, including the
registration allocation-failure path. The final decrement and list
removal are then serialized with lookup and kref_get() under
comp_list_lock. The release callback receives the mutex held and
continues to release it after unlinking the component.

This issue was found with static analysis.

Fixes: 88d162b47981 ("net/mlx5: Devcom, Infrastructure changes")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c b/drivers=
/net/ethernet/mellanox/mlx5/core/lib/devcom.c
index aed9e2a..a70011d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
@@ -146,7 +146,6 @@ mlx5_devcom_comp_release(struct kref *ref)
 {
 =09struct mlx5_devcom_comp *comp =3D container_of(ref, struct mlx5_devcom_=
comp, ref);
=20
-=09mutex_lock(&comp_list_lock);
 =09list_del(&comp->comp_list);
 =09mutex_unlock(&comp_list_lock);
 =09lockdep_unregister_key(&comp->lock_key);
@@ -189,7 +188,7 @@ devcom_free_comp_dev(struct mlx5_devcom_comp_dev *devco=
m)
=20
 =09kref_put(&devcom->devc->ref, mlx5_devcom_dev_release);
 =09kfree(devcom);
-=09kref_put(&comp->ref, mlx5_devcom_comp_release);
+=09kref_put_mutex(&comp->ref, mlx5_devcom_comp_release, &comp_list_lock);
 }
=20
 static bool
@@ -266,7 +265,8 @@ mlx5_devcom_register_component(struct mlx5_devcom_dev *=
devc,
=20
 =09devcom =3D devcom_alloc_comp_dev(devc, comp, data);
 =09if (!devcom)
-=09=09kref_put(&comp->ref, mlx5_devcom_comp_release);
+=09=09kref_put_mutex(&comp->ref, mlx5_devcom_comp_release,
+=09=09=09       &comp_list_lock);
=20
 =09return devcom;
=20

