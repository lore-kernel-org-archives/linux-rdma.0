Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076628;
	b=sc8n1Mut3TfHs1m1/4eC/s/ACJ3FitfkYiDFmhOn1SYZxh23A5zwMWyyZYTgGxI1Clm2
	 /UNH8vRxtOBAhnlSuQ4deyU9wRlAB7m18rLDLk46uSOiRk8G+l5SPSZyPwjN1ZeIEDskD
	 6MzYYGhtaAMX9Mz7/7Dlq2MDIjgbNkas6SuI5pj8MTHGMuLsVpemz+RyvjwfAAUVI6jtk
	 eZnfKdBN8krb8dblRpqBg4e0vfS8zrHquNHDMP5iKA88gBkvL+pxuucz1WtCJj9urFl0f
	 2r6e2pUWNtqsBHneUIkSx4yasBcjeynqs0Rvl5IPpCLdXQ0N3X6OnOEbM3TqLONgrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076628;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WpQsJSY2zW99xf/JvDn4HpZcyvehkto1aZFNLISLJi8=;
	b=I2jf8oHYX3ywRdLBn3nqyium63R5WkGEl34Sy4DPjLeXVC2f96QbnZBYSdTo76IWRubg
	 CG4JKzVBcIHy7jnzBPH7oygMIf5rSziJg5SvyPXx+5uGzmBLrjckbl6llo/ScTzPE2U0g
	 fiUamsXDUoGr12shztEDtXNCBLmdeyn/F07SKCdChR1fMbDrULzCqLcvqm+nL2CETALR8
	 mA3ZonhM4jUoiwFyll/JdPfd1cxPJwPDnPM738urVdLllAemE3DzDxtr3c6eyFZiKdXfA
	 MONj1vcg4uGc+i/n8KTqPX72oyR1tCCRO96Av5G9DsT87Q7FtKaMA8qckNe5C+ZkVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Qx13SQNT;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B05606A320;
	Mon, 30 Nov 2026 22:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B05606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Qx13SQNT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=WpQsJSY2zW99xf/JvDn4HpZcyvehkto1aZFNLISLJi8=; b=Qx13SQNT1KB8XqTek0OTY6J5k+
	73msjtUpF3H0XMXUw1KKMYVnProRIERz6JnwGXNUnGFwT0prZ1PBTdxCmcqW05qRXb4D1lWqcR8O2
	XPeJ5DW0V4ZFCBvKWHSTfXBnyMuwNCzuMy82p46eUJiW3GFqxyjh9zm9qVmR35r7pMGQbLU66Ow1R
	t674OXSHhmoemRrnMtlEZ9iDFcd8EqMtlkksD8/Ls8BQ90VrYVRTnipJdoWJ1uMOA4wK5TL50ZGIQ
	4jf659h/EacOVXlw0okGMuN3b6LQJY2DoQ4S8HXFvgTC8txRdgzZ5z7QZk2M1WiPF6peycpVcDhgg
	5eLb5BvwfGCsfBwZGdYaHCf5Nnv//a3WweKvB+uFfs3uRfNGlXSJP7sxwQY7f6qmD6SPi2gZWuzJw
	uewNozB2t8ig7FGd+8DsUkvyOLsjY0QmsS1rdNaw5TrX5eX+qRlQnPrVIzgSzxJq/1pLJvkh29EJm
	GCogThIEedbsJDq0+AEqef4e;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9Zo-000000005hs-3Y8r;
	Mon, 30 Nov 2026 22:10:25 +0000
From: Stefan Metzmacher <metze@samba.org>
To: netdev@vger.kernel.org
Cc: metze@samba.org,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	linux-rdma@vger.kernel.org,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 2/3] net/mlx5: support the enable_rdma devlink param in runtime cmode
Date: Mon, 30 Nov 2026 23:09:59 +0100
Message-ID: <1541f82d368a2a364c6acf1fc1334c2a5307d8a3.1796076486.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796076486.git.metze@samba.org>
References: <cover.1796076486.git.metze@samba.org>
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

The enable_rdma devlink param controls whether the RDMA auxiliary
device (mlx5_ib) is instantiated for a function, but only in
driverinit cmode. Changing it requires a devlink reload, which also
unregisters the netdev, so its addresses, routes and other
configuration are lost.

Add the runtime cmode, which unplugs or plugs only the RDMA auxiliary
device of the function and leaves the netdev alone:

  devlink dev param set pci/0000:03:00.0 name enable_rdma \
          value false cmode runtime

This has the same effect as unloading mlx5_ib, but only for this
function, i.e. port. For an Ethernet port the RoCE state of the NIC
vport is disabled again, so RoCEv2 packets reach the netdev and e.g.
rxe can be used on it. It also works for a port in InfiniBand mode.

Enabling it at runtime requires it to be enabled in driverinit cmode,
and a reload resets it to the driverinit value. The state is kept in
the new dev->priv.rdma_runtime_disabled, which mlx5_devlink_reload_up()
resets. The runtime cmode is refused in switchdev or multiport mode,
where the RDMA device isn't the plain one of this function, and while
LAG is active. A RoCE LAG activated later isn't affected by it.

Cc: Saeed Mahameed <saeedm@nvidia.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Tariq Toukan <tariqt@nvidia.com>
Cc: Mark Bloch <mbloch@nvidia.com>
Cc: netdev@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: linux-doc@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 Documentation/networking/devlink/mlx5.rst     | 11 +++
 drivers/net/ethernet/mellanox/mlx5/core/dev.c | 10 ++-
 .../net/ethernet/mellanox/mlx5/core/devlink.c | 70 ++++++++++++++++++-
 .../ethernet/mellanox/mlx5/core/mlx5_core.h   |  1 +
 include/linux/mlx5/driver.h                   |  2 +
 5 files changed, 91 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/devlink/mlx5.rst b/Documentation/networking/devlink/mlx5.rst
index 9421c89951a0..382383d05b64 100644
--- a/Documentation/networking/devlink/mlx5.rst
+++ b/Documentation/networking/devlink/mlx5.rst
@@ -23,6 +23,17 @@ Parameters
        device support for RoCE capability. Otherwise, the control occurs in the
        driver stack. When RoCE is disabled at the driver level, only raw
        ethernet QPs are supported.
+   * - ``enable_rdma``
+     - driverinit, runtime
+     - Boolean
+     - Controls whether the RDMA auxiliary device (mlx5_ib) is instantiated
+       for the function. In runtime mode it is unplugged or plugged again
+       without reloading the function, so the netdev and its configuration
+       stay. Enabling it in runtime mode requires it to be enabled in
+       driverinit mode, and a reload resets the runtime mode to the
+       driverinit value. Not supported in switchdev or multiport mode or
+       while LAG is active. A RoCE LAG activated later is not affected by
+       the runtime value of its functions.
    * - ``io_eq_size``
      - driverinit
      - The range is between 64 and 4096.
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/dev.c b/drivers/net/ethernet/mellanox/mlx5/core/dev.c
index df2e3ad01819..a9aa12dabb70 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/dev.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/dev.c
@@ -193,7 +193,7 @@ bool mlx5_rdma_supported(struct mlx5_core_dev *dev)
 	return true;
 }
 
-static bool is_ib_enabled(struct mlx5_core_dev *dev)
+bool mlx5_rdma_driverinit_enabled(struct mlx5_core_dev *dev)
 {
 	union devlink_param_value val;
 	int err;
@@ -204,6 +204,14 @@ static bool is_ib_enabled(struct mlx5_core_dev *dev)
 	return err ? false : val.vbool;
 }
 
+static bool is_ib_enabled(struct mlx5_core_dev *dev)
+{
+	if (dev->priv.rdma_runtime_disabled)
+		return false;
+
+	return mlx5_rdma_driverinit_enabled(dev);
+}
+
 static bool is_dpll_supported(struct mlx5_core_dev *dev)
 {
 	if (!IS_ENABLED(CONFIG_MLX5_DPLL))
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
index 30a97e48dda7..94bab50cf22c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
@@ -250,6 +250,8 @@ static int mlx5_devlink_reload_up(struct devlink *devlink, enum devlink_reload_a
 	*actions_performed = BIT(action);
 	switch (action) {
 	case DEVLINK_RELOAD_ACTION_DRIVER_REINIT:
+		/* a reload resets enable_rdma to its driverinit value */
+		dev->priv.rdma_runtime_disabled = false;
 		if (mlx5_dev_is_lightweight(dev)) {
 			mlx5_fw_reporters_create(dev);
 			return mlx5_init_one_devl_locked(dev);
@@ -261,6 +263,7 @@ static int mlx5_devlink_reload_up(struct devlink *devlink, enum devlink_reload_a
 			break;
 		/* On fw_activate action, also driver is reloaded and reinit performed */
 		*actions_performed |= BIT(DEVLINK_RELOAD_ACTION_DRIVER_REINIT);
+		dev->priv.rdma_runtime_disabled = false;
 		ret = mlx5_load_one_devl_locked(dev, true);
 		if (ret)
 			return ret;
@@ -793,9 +796,72 @@ static int mlx5_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int mlx5_devlink_enable_rdma_get(struct devlink *devlink, u32 id,
+					struct devlink_param_gset_ctx *ctx,
+					struct netlink_ext_ack *extack)
+{
+	struct mlx5_core_dev *dev = devlink_priv(devlink);
+
+	ctx->val.vbool = mlx5_rdma_driverinit_enabled(dev) &&
+			 !dev->priv.rdma_runtime_disabled;
+
+	return 0;
+}
+
+/*
+ * In runtime cmode the RDMA auxiliary device of this function is
+ * unplugged or plugged again, without reloading the function, so the
+ * netdev and its configuration stay. Unplugging it has the same effect
+ * as unloading mlx5_ib for this function only, e.g. the RoCE state of
+ * the NIC vport is disabled, so RoCEv2 packets reach the netdev.
+ *
+ * A reload resets it to the value of the driverinit cmode, see
+ * mlx5_devlink_reload_up().
+ */
+static int mlx5_devlink_enable_rdma_set(struct devlink *devlink, u32 id,
+					struct devlink_param_gset_ctx *ctx,
+					struct netlink_ext_ack *extack)
+{
+	struct mlx5_core_dev *dev = devlink_priv(devlink);
+	bool disable = !ctx->val.vbool;
+	int err;
+
+	if (!disable && !mlx5_rdma_driverinit_enabled(dev)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "RDMA is disabled in driverinit cmode, enable it there and reload");
+		return -EOPNOTSUPP;
+	}
+
+	if (dev->priv.rdma_runtime_disabled == disable)
+		return 0;
+	if (!mlx5_rdma_supported(dev)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "RDMA can't be changed at runtime in switchdev or multiport mode");
+		return -EOPNOTSUPP;
+	}
+	if (mlx5_lag_is_active(dev)) {
+		NL_SET_ERR_MSG_MOD(extack, "RDMA can't be changed at runtime while LAG is active");
+		return -EBUSY;
+	}
+
+	mlx5_devcom_comp_lock(dev->priv.hca_devcom_comp);
+	dev->priv.rdma_runtime_disabled = disable;
+	err = mlx5_rescan_drivers_locked(dev);
+	if (err && !disable) {
+		dev->priv.rdma_runtime_disabled = true;
+		mlx5_rescan_drivers_locked(dev);
+	}
+	mlx5_devcom_comp_unlock(dev->priv.hca_devcom_comp);
+
+	return err;
+}
+
 static const struct devlink_param mlx5_devlink_rdma_params[] = {
-	DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT),
-			      NULL, NULL, mlx5_devlink_enable_rdma_validate),
+	DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT) |
+			      BIT(DEVLINK_PARAM_CMODE_RUNTIME),
+			      mlx5_devlink_enable_rdma_get,
+			      mlx5_devlink_enable_rdma_set,
+			      mlx5_devlink_enable_rdma_validate),
 };
 
 static int mlx5_devlink_rdma_params_register(struct devlink *devlink)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
index d84d0424d04e..08bb86d649a9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
@@ -473,6 +473,7 @@ static inline u32 mlx5_sriov_get_vf_total_msix(struct pci_dev *pdev)
 
 bool mlx5_eth_supported(struct mlx5_core_dev *dev);
 bool mlx5_rdma_supported(struct mlx5_core_dev *dev);
+bool mlx5_rdma_driverinit_enabled(struct mlx5_core_dev *dev);
 bool mlx5_vnet_supported(struct mlx5_core_dev *dev);
 bool mlx5_same_hw_devs(struct mlx5_core_dev *dev, struct mlx5_core_dev *peer_dev);
 int mlx5_cmd_allow_other_vhca_access(struct mlx5_core_dev *dev,
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index b6efc01a8e36..b62d519eba8c 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -615,6 +615,8 @@ struct mlx5_priv {
 	struct mlx5_core_sriov	sriov;
 	struct mlx5_lag		*lag;
 	u32			flags;
+	/* RDMA disabled via devlink enable_rdma in runtime cmode */
+	bool			rdma_runtime_disabled;
 	struct mlx5_devcom_dev	*devc;
 	struct mlx5_devcom_comp_dev *hca_devcom_comp;
 	struct mlx5_fw_reset	*fw_reset;
-- 
2.43.0

