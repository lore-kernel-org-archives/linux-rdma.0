Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764472;
	b=gwBaqbV/FOqFKvpEvETZBFyJzqy0DuaH0faBD50C3Lljg9ujspHOMDXLPGeNmPTXwC24
	 3E/RFEQc4mFIOSsaZkvsMRQT9jUCQHALzhzWT6EfTOnS2u9K7QAhnE6CQdiLD1f7dKQ7v
	 ZXO3GyH7iDJC2g0CnEPk2a7/V/+uyAyr4DRw92nNpgmjAXdCtySdgWhf+T8JbqxUzrAab
	 /2MPtAxIWPsu8QgIlVA/EPpVdIyNeODJgxbmKFbYoPSAbCWbk36iyFIGrVvxnxGj8bi2N
	 KtvpOyMQ6R08DpLCRjDOe6juC4fqFKAruhYZJXrzokPOgC/fpS3yazf35t0gHuVexRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G5A6CEhp/et234doXIzpgmve8wNHGaxTUX3BSK0I48c=;
	b=Y0bUyaNkDSII0jBtwSBoTGzFvsUVJ3K02e75+722IqUbYXqZ/3OOS8xv43JyKHZKjt6j
	 0X/0gj4qGZsCMQ34Sc8fMg/82I4leHFS74WwVcv51l4ZpFSVax13BdDiBWAMs2Lax+10c
	 HCwWHSJ0dnZWK7+jhkAkNT430cPrNzVZSAo95vSAM5j3dtgRdJauiLXHq7WIXKeHGT3Gj
	 fR1UymSvnIIYesaTbDmSpedzhIdwR4pJ7QnGN8w6ovn9CESQ00FCxl+2RGSKZSPrpnyNa
	 PM92mLGcbAA/ZB6yB1OMXxZWL9a0D3u8S0Exm0/lsVPhe34G0aHe06ucayQiuGnY79w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BIx0l/Xg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE7E606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIx0l/Xg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82601F000D9;
	Sun, 20 Dec 2026 11:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764472;
	bh=G5A6CEhp/et234doXIzpgmve8wNHGaxTUX3BSK0I48c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BIx0l/XgcyjF48fPsMf1CpnOmvpA1n+TpPBA6e3SFxjUlLJScOmL4WvQbDbcQO0Dl
	 pleBBG3016JUa8JgRJBnVdB9o3FAay05N433Kejvd+djkDL5uWxkez1LTAcakcSy6o
	 Zfj9GGvNx7vhL2+i9xnfA4pV7LQwbDAaVbSD7QL6M8WEdSulZi0AriJmVuWB2C5c+X
	 jAnLMpM2uoBMK0F6OmiZfgAtv8fiw3GcCj6K+ZiXAMfjVAFOQh/If418XQMeB6cFA2
	 6Lu1ySdGN3YA6VcIE+oxJhFHUKOGDcBTPeDnvaEPAzT38N7okb4SFeSZ+qGd1467jm
	 Zjqr9TM6zBqnQ==
From: Geliang Tang <geliang@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>
Cc: Geliang Tang <geliang@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [PATCH rdma-next 3/3] selftests: rdma: check rxe device netns in rping test
Date: Sun, 20 Dec 2026 19:00:43 +0800
Message-ID: <75ea27704af33c1aa0a5d74d25dd6c901bde881a.1797764032.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797764032.git.geliang@kernel.org>
References: <cover.1797764032.git.geliang@kernel.org>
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

The rxe_rping_between_netns test runs in the default shared netns mode.
All RDMA devices are visible in all namespaces there. The test can not
detect whether the rxe device belongs to the right namespace.

Switch the RDMA netns mode to exclusive before creating the links. Skip
the test if this mode is not supported. Check that rxe0 is visible in the
namespace and not visible in init_net. This verifies that rxe allocates
the device in the netdev namespace.

Restore the previous netns mode in cleanup. Retry the restore because it
can fail with -EBUSY until the namespace teardown completes.

Signed-off-by: Geliang Tang <geliang@kernel.org>
---
 .../selftests/rdma/rxe_rping_between_netns.sh | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/testing/selftests/rdma/rxe_rping_between_netns.sh b/tools/testing/selftests/rdma/rxe_rping_between_netns.sh
index e7554fbb8951..f0d95fd5be1b 100755
--- a/tools/testing/selftests/rdma/rxe_rping_between_netns.sh
+++ b/tools/testing/selftests/rdma/rxe_rping_between_netns.sh
@@ -19,6 +19,12 @@ cleanup() {
     ip netns exec "$NS" rdma link del rxe0 2>/dev/null
     ip link delete "$VETH_B" 2>/dev/null
     ip netns del "$NS" 2>/dev/null
+    if [ -n "$OLD_MODE" ]; then
+        for _ in $(seq 1 50); do
+            rdma system set netns "$OLD_MODE" >/dev/null 2>&1 && break
+            sleep 0.1
+        done
+    fi
     modprobe -r rdma_rxe 2>/dev/null
 }
 trap cleanup EXIT
@@ -36,6 +42,16 @@ fi
 
 modprobe rdma_rxe || { echo "Failed to load rdma_rxe"; exit 1; }
 
+OLD_MODE=$(rdma system show 2>/dev/null | sed -n 's/.*netns \([^ ]*\).*/\1/p')
+if [ -z "$OLD_MODE" ]; then
+    echo "SKIP: cannot read RDMA netns mode" >&2
+    exit $KSFT_SKIP
+fi
+if ! rdma system set netns exclusive >/dev/null 2>&1; then
+    echo "SKIP: rdma netns exclusive not supported" >&2
+    exit $KSFT_SKIP
+fi
+
 # --- Setup Network Topology ---
 echo "Setting up network namespace and veth pair..."
 ip netns add "$NS"
@@ -55,6 +71,14 @@ ip link set "$VETH_B" up
 echo "Creating RDMA links..."
 ip netns exec "$NS" rdma link add rxe0 type rxe netdev "$VETH_A"
 rdma link add rxe1 type rxe netdev "$VETH_B"
+if ! ip netns exec "$NS" rdma dev show rxe0 >/dev/null 2>&1; then
+    echo "FAILURE: rxe0 not in namespace" >&2
+    exit 1
+fi
+if rdma dev show rxe0 >/dev/null 2>&1; then
+    echo "FAILURE: rxe0 visible in init_net" >&2
+    exit 1
+fi
 
 # Verify UDP 4791 is listening
 check_port() {
-- 
2.55.0

