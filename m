Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832571;
	b=3sBbPNy9mwuIUSBNzPGpJ9rBlec8fHcUaokkWFdYkO4NA2kSbqHb+kzwT42131f7xDYg
	 vbG59cOSRd0KjDTGiAL/xHl66tnI4+QcftyJohYpFUHP6V13vmHfLoxYmhnezwPvb3k+H
	 WN+DdOeaNJxNuKJ7Q6M7LbQnEdspvxQ7ZEeVUrgH6c04maBo0FabwIwF986/ySYLgP+b2
	 5SRw5DOgQhIeeRvfwLFSsJfKFbRa1X5prRxgzTmHH45PpOU6edbhK5vAYJpnROWItwILR
	 Fufx8qXoSFJmX1rjXZW8afhORDOa/4IUfw7N34A4bzw3Dy26OH13acsdEakHJ21EW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832571;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O83WSpoMbuc9ANPt/lKaWTTfUkkHGMkxEVdQPMxan70=;
	b=OOuMfGlUQY4+lnEbncoS76h0lhgOLj/2hHh+1rZhg0MqJxD93Xxm6XPQqkl4aO3v8rhD
	 KhX6e76/8LFWhhOLZp7/kkAHeBl+q1syh9JRzuYCN0l3Paoz2S8TaEt08f8P3XCllEMnC
	 wrJstJaPTUXpvFx6H51dgSdIWhE+0tc27FuSHtlbj/xOnfE6QVKPjdslPg34+Cf2AmZBg
	 ZIkWPVmh8RAmiN4cLJvmEioNTbobFSKCvbczd9qL9Xt4m60UOn1tQfoQRuJ+0KGL2wJdf
	 N6bSsgId3FeNGrw6gs35HifttP/I2mWPBoRksw5OsBmGceJRY+sPjPxdJzJkgUSkDfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=MNzeLWwi;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA7E606A68F;
	Wed,  9 Dec 2026 16:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA7E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=MNzeLWwi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832569; bh=XdoL08BYedpKukVaojZiQBEAS27ym3CBIS5kRl6M63Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MNzeLWwiWQkCpCetzB3Jaa88FXyzb4pPrEuvgXpgMyh/jK7S8cHznUw0ZuTEozIZP
	 bNq967ZeYUrGaKd1vANvEc8I8oVzQxzgffDZQRzaqA46w5bQ9d7UpM65dJG5WHwVCw
	 dpi/FEnO247kG9I6K+nL7WeQ/pK6bjs3i1cx/XOBGOhls4UUFVxmGGZoBE0brmNhGE
	 rCwpKQxkt8gfYxVMx2EUMSVsqS3gmHDpYuW5FwDJW0ahFMJU5bqhAg5b1dX66WMmth
	 6JUr3tOvE2YklILDavwGdleNOqtS1jR1zhVHtfZXcaOVBO+rGqvgfhQTYnpxjOpikF
	 cPPKqRe5VaYIQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id EFA1944C00DD;
	Wed,  9 Dec 2026 17:09:28 +0100 (CET)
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
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 4/6] selftests: forwarding: tc_flower: test the GTP-U TEID key
Date: Wed,  9 Dec 2026 17:09:17 +0100
Message-ID: <20261209160921.274900-5-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209160921.274900-1-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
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

A filter on a block of TEIDs must match a TEID inside the block and no
TEID outside it. A second filter proves that the frame outside the block
reaches the device. A TEID without UDP destination port 2152 must be
refused.

A probe filter must dump the key first. An old tc refuses the key and an
old kernel drops it. The test then only logs this. The test only needs the
software match and does not run in the skip_sw pass.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../selftests/net/forwarding/tc_flower.sh     | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/testing/selftests/net/forwarding/tc_flower.sh
index b58909a93112..9fbfb8b29deb 100755
--- a/tools/testing/selftests/net/forwarding/tc_flower.sh
+++ b/tools/testing/selftests/net/forwarding/tc_flower.sh
@@ -3,6 +3,7 @@
 
 ALL_TESTS="match_dst_mac_test match_src_mac_test match_dst_ip_test \
 	match_src_ip_test match_ip_flags_test match_pcp_test match_vlan_test \
+	match_gtpu_teid_test \
 	match_ip_tos_test match_indev_test match_ip_ttl_test
 	match_mpls_label_test \
 	match_mpls_tc_test match_mpls_bos_test match_mpls_ttl_test \
@@ -280,6 +281,63 @@ match_vlan_test()
 	log_test "VLAN match ($tcflags)"
 }
 
+match_gtpu_teid_test()
+{
+	local ret
+
+	RET=0
+
+	# The test only needs the software match
+	if [[ $tcflags == "skip_sw" ]]; then
+		return 0
+	fi
+
+	# An old tc refuses the key and an old kernel drops it
+	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
+		$tcflags ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 \
+		action drop 2> /dev/null
+	tc filter show dev $h2 ingress pref 1 | grep -q "gtpu_teid 256/0xf00"
+	ret=$?
+	tc filter del dev $h2 ingress protocol ip pref 1 handle 101 flower \
+		2> /dev/null
+	if [[ $ret -ne 0 ]]; then
+		echo "SKIP: tc or the kernel lacks the GTP-U TEID key"
+		return 0
+	fi
+
+	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
+		$tcflags ip_proto udp gtpu_teid 300 action drop 2> /dev/null
+	check_fail $? "Accepted a TEID without UDP destination port 2152"
+
+	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
+		$tcflags ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 \
+		action drop
+	tc filter add dev $h2 ingress protocol ip pref 2 handle 102 flower \
+		$tcflags ip_proto udp dst_port 2152 gtpu_teid 600 action drop
+
+	# G-PDU header with TEID 300
+	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
+		-t udp "sp=2152,dp=2152,p=30:ff:00:00:00:00:01:2c" -q
+
+	tc_check_packets "dev $h2 ingress" 101 1
+	check_err $? "Did not match a TEID inside the mask"
+
+	# G-PDU header with TEID 600
+	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
+		-t udp "sp=2152,dp=2152,p=30:ff:00:00:00:00:02:58" -q
+
+	tc_check_packets "dev $h2 ingress" 102 1
+	check_err $? "Did not receive the TEID outside the mask"
+
+	tc_check_packets "dev $h2 ingress" 101 1
+	check_err $? "Matched a TEID outside the mask"
+
+	tc filter del dev $h2 ingress protocol ip pref 2 handle 102 flower
+	tc filter del dev $h2 ingress protocol ip pref 1 handle 101 flower
+
+	log_test "GTP-U TEID match ($tcflags)"
+}
+
 match_ip_tos_test()
 {
 	RET=0
-- 
2.43.0

