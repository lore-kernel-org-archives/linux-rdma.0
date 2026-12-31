Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695496;
	b=VPz+ugSbQUYxauIIBcmFsIMK8XtJNDmwnb+VSyGrKTYi2K3yIMwenwnEUDrkPlby0+r4
	 iVHLV+/AMmokVP4FQO2zxikjtMR0DtobgaOCXZAEokcbAo4TGZRQ21qt0sJobMwUHg0FU
	 qIY9cZs62pjz7zElMO2B46UYQtd62j1AKmS8DbeO5KJ/+uX9qBeIts8qNfrwTT2T4o8/U
	 MehLv/1jwOTPBLy/rpVIALtbK51Eoa0gitcEBSca5Fn7jj+Lqz6sKNElCoOi9VicNODnH
	 qAHTz3yKQeuft1ZsrNekGKACdI4zpgrfAMmrEC1QVZfJDBmiHiZyfwbbvvfJkDyOy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695496;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IqCLXkOWlQMRPddNjIL8MunUH1dwknmAcl4AG+vN9FU=;
	b=5CQ4A8+6a+CxKkbM6/kahXCq39xB4NoccunS3qBR3la76uQv1O1MaXAuYzHEVjC+sSX0
	 P8LITRxdC/wOLRliRvxpzN6RXH+tJzQYKNtzrlq1TLz2d9UUZPGwF0gS7Mn6QSPRBNkZj
	 WwqJ/im38CYUbz1EDY+axupe7YGrMQH3tgScjxPJLJPQqXsgRGL2zyZkAQG55GkEJ05Jw
	 Dx7R3wCo5tJrYZQ/Z7PFc1HBMltdXzbCwdJZXONe4CO5rCjKQl0s/EdDfW8PIbW9ma9sn
	 hal+HtdLiT8EElCZAhD3Lor/R5lfWjMSpWJ1DUdBC2QJZmyXSTWafE+qVU8xU3p1rgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=C4f6ysgG;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C83606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 05:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=C4f6ysgG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798695494; x=1798954694;
	bh=IqCLXkOWlQMRPddNjIL8MunUH1dwknmAcl4AG+vN9FU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=C4f6ysgGn65zP+JgpkgrMIQtH9AEVwufUwTWIKJstMoyTzpDjLiSjmQkjPEws/21m
	 0jZpdNqo88fmHeJggZei0JXuavYAz5zM3vihvL8sGhlqdPaMS/iuOfRxL3m53sql99
	 UjOavyYs8wlvXOIgB8WvznUIQoTKvWX224Exm1A3uGp9J3am5ir8TWq//9G9NwfbvW
	 6+dEVJdjzbNJqx2frEA6Lq+2iKpyb85tcKaY7KVUwy4YAq82HPOPX5SVyly+O1s8Ul
	 HkivPa26LcPp7jSpwoLLKJENIwlphiM+73l61+B9c/iITAZ/NAo8gntwabrfUJ3Ixu
	 NAMfpDMZna84g==
Date: Thu, 31 Dec 2026 05:38:09 +0000
To: netdev@vger.kernel.org, linux-rdma@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shay Drori <shayd@nvidia.com>
Subject: [PATCH net v2] net/mlx5: Skip released devcom components during lookup
Message-ID: <20261231.mlx5-devcom-v2.01739fd7af332e7f@jaeyeong.cc>
In-Reply-To: <26587e06-8baf-462c-bc52-a254e284b249@nvidia.com>
References: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc> <26587e06-8baf-462c-bc52-a254e284b249@nvidia.com>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 9ca82a80b07b81f914fa6f393ed53583df050c8c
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

Use kref_get_unless_zero() in devcom_component_get() and skip components
whose reference count has already reached zero. Lookup holds
comp_list_lock, so the release callback cannot remove or free a
component while its reference count is being checked. Registration can
reuse another live match or allocate a new component if none exists.

This issue was found with static analysis.

Compile-tested devcom.o on x86_64 with Clang 22. Not tested on real
hardware.

Fixes: 88d162b47981 ("net/mlx5: Devcom, Infrastructure changes")
Suggested-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

Changes in v2:
- Use kref_get_unless_zero() during lookup, as suggested by Shay Drori.
- Keep the existing kref_put() sites and release callback unchanged.
- Rebase onto net (32e1a480465c).

 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c b/drivers=
/net/ethernet/mellanox/mlx5/core/lib/devcom.c
index aed9e2a74..e4df44d6b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
@@ -224,7 +224,8 @@ devcom_component_get(struct mlx5_devcom_dev *devc,
 =09devcom_for_each_component(comp) {
 =09=09if (devcom_component_equal(comp, id, attr)) {
 =09=09=09if (handler =3D=3D comp->handler) {
-=09=09=09=09kref_get(&comp->ref);
+=09=09=09=09if (!kref_get_unless_zero(&comp->ref))
+=09=09=09=09=09continue;
 =09=09=09=09return comp;
 =09=09=09}
=20

base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6

