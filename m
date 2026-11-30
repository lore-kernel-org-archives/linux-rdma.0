Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076635;
	b=T6UAjLGfEFu1Vq7g0sr/YVIrkSN5eG02kpgso+nQxw9g4dGLgjp1DxngYEKa50vlvWC9
	 EPizhdccoBM2hQcXRIKCZQNG1wET8m8kercZVvEkb1ycolmo1Pcy08DWJflP1nGZZfcHY
	 JLghn1SAJ3Re3cTdjcOv1wgun4wkmKxV/3MrKFuaGJqADGbwQiEOAF2/RfR4zm/KsEt0t
	 7gCw1UlkUb57hEvokKca0LT5PnOFeuGBex89xWV/4985Tq2fd6/RBHrWJvvwWxjzFEg2Z
	 T/xxgaFUU9XoB3EwDWH7uOcC7kysjRpU9Cp30ZISNhdYfTsxbpiRcRBmBGivweYgd0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NYuUz8WwADW6NQ3L5sI1R4eqIxxyBH9fdlHkc9AMhJ0=;
	b=N7Cvva6kltxWLkeOz85OOo3O0u00mcaLzny3qTjCesxwm9ESBnEbjq52egQsCgSvebhd
	 TfJ+YGgk/Rk1ta04ERuiYiCfZ8+TL2X8w6Bis0t8rWbmRlBQWmU3T76+F68aUupi2yPcX
	 kh9AivGszoTgfF40Wi+WoKEOXuVYnR7M6mYGB1tuxn/rQ6t6qPAYj09YYettPVGLisRXe
	 o0KalG887x4zLq0anZFDO845rhhv+3lBlH9UK1Iq3d556+krUdPFWjPY1nPKgqWu4iPiz
	 CFkeBtR3XQXHY1R+fPj4utpwlKSagdPEYyiWMXg4PIZI2QBQvYbYyC3bZuS2a2Ht4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="QRDAO9b/";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD872606A32A;
	Mon, 30 Nov 2026 22:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD872606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=QRDAO9b/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=NYuUz8WwADW6NQ3L5sI1R4eqIxxyBH9fdlHkc9AMhJ0=; b=QRDAO9b/1VZP6EimIRTOHNXUAe
	n9/svkU+dBRiPpnmhEm0PRDg4y5MTu7E/YjXl01vnlPHW7xmr61I2Og/dMo/fSzBo7WEh8pOv30Mk
	ycJE6Pvjbc81B34RHRWcEx0vWHZC89iHSoM4Or6kCUKEfyZ9IqzF47ZMht/fL05eZwrJj3155r7zi
	5/8CByhL1Y6g3v/d03s9Q7NRH2iaKnjevwESW6uuw6PooDIIxQ9FUTXUt1+gv90RwQaJHA0szCcVO
	5HhR0IX3BXVFzYG+NT5WjHu2ValcEj01snhaR3aHMGizIKTyQwWhA4NpHEetI+xer4SeD9NG+wx7P
	N7/eIrpbA40AacMpQU9UQvXNF5En1g8btXFTDJYyHnDzWCZCyjDytZzHpuZweJYvdvQt0IZDODzdR
	0YNUz8FV5y0LUMdI0QJ+yGlx5aQ3lwUxLiDcBsYvKE7Qsiua7iMfRMwNETTPeNaRfnkpm7AjM6S8R
	/VAdObKn2uyMDSzevZaO4akR;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9Zw-000000005iK-0R9Z;
	Mon, 30 Nov 2026 22:10:32 +0000
From: Stefan Metzmacher <metze@samba.org>
To: netdev@vger.kernel.org
Cc: metze@samba.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Leon Romanovsky <leon@kernel.org>,
	intel-wired-lan@lists.osuosl.org,
	linux-rdma@vger.kernel.org,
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
Subject: [PATCH net-next 3/3] ice: support the enable_rdma devlink param in runtime cmode
Date: Mon, 30 Nov 2026 23:10:00 +0100
Message-ID: <04b80a45d0b1544b0b32e9ee72223f09005fa51c.1796076486.git.metze@samba.org>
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
device (irdma) is instantiated, but only in driverinit cmode. Changing
it requires a devlink reload, which also unregisters the netdev, so
its addresses, routes and other configuration are lost.

Add the runtime cmode, which only unplugs or plugs the RDMA auxiliary
device and leaves the netdev alone:

  devlink dev param set pci/0000:03:00.0 name enable_rdma \
          value false cmode runtime

Unlike setting both enable_roce and enable_iwarp to false, the
selected RDMA protocol is kept, and the auxiliary device stays
unplugged after a reset or when switching between RoCEv2 and iWARP,
as ice_plug_aux_dev() checks the new ICE_FLAG_RDMA_RUNTIME_DIS.

Enabling it at runtime requires it to be enabled in driverinit cmode
and enable_roce or enable_iwarp to be set, and a reload resets it to
the driverinit value, like for mlx5.

Cc: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: Jiri Pirko <jiri@resnulli.us>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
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
 Documentation/networking/devlink/ice.rst      |  7 ++
 .../net/ethernet/intel/ice/devlink/devlink.c  | 66 ++++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice.h          |  1 +
 drivers/net/ethernet/intel/ice/ice_idc.c      |  5 +-
 4 files changed, 75 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 792e9f8c846a..0db36e85e522 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -22,6 +22,13 @@ Parameters
    * - ``enable_iwarp``
      - runtime
      - mutually exclusive with ``enable_roce``
+   * - ``enable_rdma``
+     - driverinit, runtime
+     - Controls whether the RDMA auxiliary device (irdma) is instantiated.
+       In runtime mode it is unplugged or plugged again without reloading
+       the PF, so the netdev and its configuration stay. Enabling it in
+       runtime mode requires it to be enabled in driverinit mode, and a
+       reload resets the runtime mode to the driverinit value.
    * - ``tx_scheduling_layers``
      - permanent
      - The ice hardware uses hierarchical scheduling for Tx with a fixed
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..8d816631df69 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -1268,6 +1268,9 @@ static int ice_devlink_reinit_up(struct ice_pf *pf)
 	if (err)
 		goto unroll_pf_init;
 
+	/* a reload resets enable_rdma to its driverinit value */
+	clear_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+
 	/* No need to take devl_lock, it's already taken by devlink API */
 	err = ice_load(pf);
 	if (err)
@@ -1626,6 +1629,62 @@ ice_devlink_msix_min_pf_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int ice_devlink_enable_rdma_get(struct devlink *devlink, u32 id,
+				       struct devlink_param_gset_ctx *ctx,
+				       struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+
+	ctx->val.vbool = ice_is_rdma_ena(pf) &&
+			 !test_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+
+	return 0;
+}
+
+/*
+ * In runtime cmode the RDMA auxiliary device is unplugged or plugged
+ * again, without reloading the PF, so the netdev and its configuration
+ * stay. While it is disabled, ice_plug_aux_dev() does nothing, e.g. after
+ * a reset or when switching between RoCEv2 and iWARP. A reload resets it
+ * to the value of the driverinit cmode.
+ */
+static int ice_devlink_enable_rdma_set(struct devlink *devlink, u32 id,
+				       struct devlink_param_gset_ctx *ctx,
+				       struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	bool disable = !ctx->val.vbool;
+	int ret;
+
+	if (!disable && !ice_is_rdma_ena(pf)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "RDMA is disabled in driverinit cmode, enable it there and reload");
+		return -EOPNOTSUPP;
+	}
+
+	if (test_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags) == disable)
+		return 0;
+
+	if (disable) {
+		set_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+		ice_unplug_aux_dev(pf);
+		return 0;
+	}
+
+	if (!pf->cdev_info || !pf->cdev_info->rdma_protocol) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Neither enable_roce nor enable_iwarp is set");
+		return -EOPNOTSUPP;
+	}
+
+	clear_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+	ret = ice_plug_aux_dev(pf);
+	if (ret)
+		set_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+
+	return ret;
+}
+
 static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 					    union devlink_param_value *val,
 					    struct netlink_ext_ack *extack)
@@ -1654,8 +1713,11 @@ static const struct devlink_param ice_dvl_rdma_params[] = {
 			      ice_devlink_enable_iw_get,
 			      ice_devlink_enable_iw_set,
 			      ice_devlink_enable_iw_validate),
-	DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT),
-			      NULL, NULL, ice_devlink_enable_rdma_validate),
+	DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT) |
+			      BIT(DEVLINK_PARAM_CMODE_RUNTIME),
+			      ice_devlink_enable_rdma_get,
+			      ice_devlink_enable_rdma_set,
+			      ice_devlink_enable_rdma_validate),
 };
 
 static const struct devlink_param ice_dvl_msix_params[] = {
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c0..98555265fbaa 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -526,6 +526,7 @@ enum ice_pf_flags {
 	ICE_FLAG_GNSS,			/* GNSS successfully initialized */
 	ICE_FLAG_DPLL,			/* SyncE/PTP dplls initialized */
 	ICE_FLAG_LLDP_AQ_FLTR,
+	ICE_FLAG_RDMA_RUNTIME_DIS,	/* enable_rdma disabled in runtime cmode */
 	ICE_PF_FLAGS_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_idc.c b/drivers/net/ethernet/intel/ice/ice_idc.c
index 102d63c3018b..01a14b9f8f6a 100644
--- a/drivers/net/ethernet/intel/ice/ice_idc.c
+++ b/drivers/net/ethernet/intel/ice/ice_idc.c
@@ -299,9 +299,10 @@ int ice_plug_aux_dev(struct ice_pf *pf)
 	int ret;
 
 	/* if this PF doesn't support a technology that requires auxiliary
-	 * devices, then gracefully exit
+	 * devices, or it was disabled via enable_rdma in runtime cmode,
+	 * then gracefully exit
 	 */
-	if (!ice_is_rdma_ena(pf))
+	if (!ice_is_rdma_ena(pf) || test_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags))
 		return 0;
 
 	cdev = pf->cdev_info;
-- 
2.43.0

