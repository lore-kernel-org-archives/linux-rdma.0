Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278073;
	b=U7LV5wTvbePfFNAqFnMBfm4yM9em6Rg0c7fR1scPUX73sJ6pc/Bt8XkNbiIgiNlAJshJ
	 BL3EGZkzj5J7uTpACHKUAooeQwM38adY+FIq/v0mh7s3unWetkIGuqPMes9GD69+j7VSt
	 QeN5XlbZc9aaQ8Ha84a0YWq7ge/WdV+/XtPmn+LrFufsqH/79z9X8vWXe4rbGEajGE8ul
	 QvH1tNGO3rerSP8/WzhHmxUm2NfFKdss7a6eIA9Mhx/BJYrL5i9U5dPpuypF30808IjSA
	 dTefgIts1CygWl4j4pZkI6mmpvnKjN9A9plYHaISWLDLKtltYwnyA/djYAQjA6zDgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c8NgpR0edXcuexq8zQ4I7dlE7Wh6Q3hEnIQMANzmEig=;
	b=nJDhd39fYbnwHTJAyiTPQz9jVpNhjOYcYTy0QI/kfCbRKIyQwvWQZklzwWfH1YG53b4H
	 B0Id36pFEliMqACIIwGc+4gsXfDQV2xY6foNbUpwl7KBWpxht86RT6XJ63EMebO2KYdwj
	 mtB+ZhRHCFp/Nc55y9zKCXxExUwxFdwnW2nEDALy9gV3toVAvkaqWjHuwRl63Ycj/YOGX
	 3ylGTgWMrX/VYXfvfhd+jpSWktp5EY+J+x1jc6s58RdbVeeWswvxqlcya4hZApgy27pnH
	 0tR2IIxbjd3CYG+Lo8Fu6qWRMkYoHgXpnJ4+GeIEiyq8DgL7RlNUJIBpAZVB5GrjG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=SxrrrV4P;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE626606A321;
	Mon, 14 Dec 2026 19:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE626606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=SxrrrV4P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797278071; bh=meo60nCI5QQ01wWhVlb3HA44ajWp1UG2bQRNvywyZR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SxrrrV4P+s59xJlqVlwlH+TwVxOvN8PgRlYFScbOLJ+noxh5kBzyz4U0wZQjV867h
	 fbP4uG2kbm9ExcDbI/467TF1En8Na7JMj4r1fqNVQWagBCH96BvXncVSeEjo6NxD46
	 myz42hpBy973iy5zK8drbA/yYO0lRt03RFhahMqBUrBUNfAqihd7tu/yK20snDFKX7
	 FlMNbARfmI1elsZBhc8imFT80LM4ptm8bqEEKX7rftE2Wi6ZyTjLwwHM4w8Xk1T0je
	 uRc/Ntajj0ckdatWzAripLYjFpcDa9tYDqnlE3KWRq4uPU6SggbgUQjH5qQfbY3Ip9
	 KriLcF6dQP8kw==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id D4CDF44C082F;
	Mon, 14 Dec 2026 20:54:30 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 3/4] net/mlx5: E-Switch, block only mode changes for postdecrypt_chain
Date: Mon, 14 Dec 2026 20:54:17 +0100
Message-ID: <20261214195423.1399212-4-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214195423.1399212-1-acassen@corp.free.fr>
References: <20261214195423.1399212-1-acassen@corp.free.fr>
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

Each offloaded TC filter holds the eswitch user_count. This counter
blocks an eswitch mode change and the creation of the IPsec tables. The
filters of postdecrypt_chain have to coexist with IPsec packet offload.

Count them in mode_user_count. This counter only blocks the mode
change.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c   |  6 +++---
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c | 15 +++++++++++----
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h |  6 ++++--
 .../mellanox/mlx5/core/eswitch_offloads.c         |  7 +++++++
 4 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 395702bb751f..ea808987e097 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -5045,7 +5045,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	if (err)
 		goto esw_release;
 
-	mlx5_esw_get(priv->mdev);
+	mlx5_esw_get(priv->mdev, is_postdecrypt_chain_filter(priv, f));
 
 	rcu_read_lock();
 	flow = rhashtable_lookup(tc_ht, &f->cookie, tc_ht_params);
@@ -5091,7 +5091,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	mlx5e_flow_put(priv, flow);
 out:
 	mlx5e_tc_unblock_accel_offload(dev, priv);
-	mlx5_esw_put(priv->mdev);
+	mlx5_esw_put(priv->mdev, is_postdecrypt_chain_filter(priv, f));
 esw_release:
 	mlx5_esw_release(priv->mdev);
 	return err;
@@ -5134,7 +5134,7 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	mlx5e_flow_put(priv, flow);
 
 	mlx5e_tc_unblock_accel_offload(dev, priv);
-	mlx5_esw_put(priv->mdev);
+	mlx5_esw_put(priv->mdev, is_postdecrypt_chain_filter(priv, f));
 	return 0;
 
 errout:
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
index 174197f69888..cb7e9fa1689f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.c
@@ -2991,28 +2991,35 @@ void mlx5_esw_release(struct mlx5_core_dev *mdev)
 		up_read(&esw->mode_lock);
 }
 
+static atomic64_t *esw_user_count(struct mlx5_eswitch *esw, bool mode_only)
+{
+	return mode_only ? &esw->mode_user_count : &esw->user_count;
+}
+
 /**
  * mlx5_esw_get() - Increase esw user count.
  * @mdev: mlx5 core device.
+ * @mode_only: the user only blocks the eswitch mode change.
  */
-void mlx5_esw_get(struct mlx5_core_dev *mdev)
+void mlx5_esw_get(struct mlx5_core_dev *mdev, bool mode_only)
 {
 	struct mlx5_eswitch *esw = mdev->priv.eswitch;
 
 	if (mlx5_esw_allowed(esw))
-		atomic64_inc(&esw->user_count);
+		atomic64_inc(esw_user_count(esw, mode_only));
 }
 
 /**
  * mlx5_esw_put() - Decrease esw user count.
  * @mdev: mlx5 core device.
+ * @mode_only: the user only blocks the eswitch mode change.
  */
-void mlx5_esw_put(struct mlx5_core_dev *mdev)
+void mlx5_esw_put(struct mlx5_core_dev *mdev, bool mode_only)
 {
 	struct mlx5_eswitch *esw = mdev->priv.eswitch;
 
 	if (mlx5_esw_allowed(esw))
-		atomic64_dec_if_positive(&esw->user_count);
+		atomic64_dec_if_positive(esw_user_count(esw, mode_only));
 }
 
 /**
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
index bcf053b0a38d..04ff17bcfa7e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
@@ -411,6 +411,8 @@ struct mlx5_eswitch {
 	 */
 	struct rw_semaphore mode_lock;
 	atomic64_t user_count;
+	/* Users that only block the eswitch mode change */
+	atomic64_t mode_user_count;
 	wait_queue_head_t work_queue_wait;
 
 	/* QoS changes are serialized by either the shared devlink (dev->shd)
@@ -944,8 +946,8 @@ void mlx5_esw_event_notifier_unregister(struct mlx5_core_dev *dev,
 
 bool mlx5_esw_hold(struct mlx5_core_dev *dev);
 void mlx5_esw_release(struct mlx5_core_dev *dev);
-void mlx5_esw_get(struct mlx5_core_dev *dev);
-void mlx5_esw_put(struct mlx5_core_dev *dev);
+void mlx5_esw_get(struct mlx5_core_dev *dev, bool mode_only);
+void mlx5_esw_put(struct mlx5_core_dev *dev, bool mode_only);
 int mlx5_esw_try_lock(struct mlx5_eswitch *esw);
 int mlx5_esw_lock(struct mlx5_eswitch *esw);
 void mlx5_esw_lock_wait(struct mlx5_eswitch *esw);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
index 22a8ddb64426..841895da5b0a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -4636,6 +4636,13 @@ int mlx5_devlink_eswitch_mode_set(struct devlink *devlink, u16 mode,
 	if (cur_mlx5_mode == mlx5_mode)
 		goto unlock;
 
+	if (atomic64_read(&esw->mode_user_count) > 0) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Can't change mode, E-Switch is busy");
+		err = -EBUSY;
+		goto unlock;
+	}
+
 	if (esw->offloads.num_block_mode) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "Can't change eswitch mode when IPsec SA and/or policies are configured");
-- 
2.43.0

