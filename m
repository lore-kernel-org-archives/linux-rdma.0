Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271316;
	b=Q3wt1blWwFo78wsIPBQwyppGhKQKdaN6QQdmJvevmkFn6KhW+Rgn1RSexQXJgo4YFP9f
	 yCE2bij5burCgUuC7WhkTvj27stUyZ6N2w8rnpWYh0oKF1MJevtP2itjQHjHJJ4wj79oS
	 V6Ep9CezmF76sNgfqbm3eywdpkP8vwXRDA7gOVvOFPXzQ0axXeqTBjx1IYmUaD7ZOvSV6
	 ST3GCkhz4ZnW+Wl9MV0euNAbbB/aX2NNVKQtuP8F3NbFqtlocSGOo5qecKd5SsOjM8p/H
	 QO57WwPmKVkDb1ZovkQkXoHPZNz7uUyki6Q4nYHEcSCZQ8JlIl0LWGxcVlZ36HbNvNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RGdarlxuxkNbJ+4HE4fDLiA7W8pZeDsSs/scq4RRyRE=;
	b=js+m9DHVImc6nm6sdHl6ZJozUJP4hsLCvDHPWUB3EuAF5Degc+wPqipo+YiQtHzdnC5r
	 F7/5rumtvHgi1BFv9X/su15dqhYWY00MwjUGc8dkQZELR8pvueM2I63sdmgLcQt0Js6qY
	 5u6F/UI1uTX25b8w/JzeJdXSOeyG5+WUtKefusuCHvnJi3cD7TBJNVRbJfUR3rOczLITK
	 s01F2tTJRk9i/kZrlGE6ksmbh/uf3l6pz3b8YU+D2TDpVWZ9vCwa7jV6AtyKCUajbl9zB
	 k1B/9UUbZUU9KhOupMT8UnL2G0PxBVZJWKGIwLZdPNNFpkYu4oAkkFyLQdcnqXuposA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=PtRAZjUc;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8CE606A326;
	Mon, 14 Dec 2026 18:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8CE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=PtRAZjUc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797271314; bh=of5gM1kcrFP9+4u0SmggCLXlZxpKKtbCL1M2puDoojU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PtRAZjUcfwlnfn3SANbIgHN0iprvEe38ZRj3ap4foxVS0uLDFe4HOhDBYVYlZ/TLG
	 JpwCeDpaSqqvZ/eyH1o8+pAT9IWns2lKLOCyC9xXjrEU8gw9d2ooaMMlHq1he7v06O
	 0B0M4M+9gr/BhngXvXUz63+YFka1cENQtTJG/08hQObe+VNumYQRv4wfmNqwjWEltX
	 dR7DKE4M+Xga9OACyan1XsLII9hlX6WjHbDp6CpwekBGZsIGPjcjlSpZU0zrgRKhOu
	 z497TODsJ9fSK6KIzxNUE/0S/QYhgX0/qIwNB1oLIpfXO6Ib5kE6dhrG5XypGPJTWL
	 zgE7Sn9JnHKlw==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id EF04744C6E46;
	Mon, 14 Dec 2026 19:01:53 +0100 (CET)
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
Subject: [PATCH net-next v5 4/6] selftests: forwarding: tc_flower: test the GTP-U TEID key
Date: Mon, 14 Dec 2026 19:01:40 +0100
Message-ID: <20261214180145.1290933-5-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214180145.1290933-1-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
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
TEID outside it. It must also ignore a header with another GTP version. A
second filter proves that the frame outside the block reaches the device.
A TEID without UDP destination port 2152 must be refused.

The test is skipped when tc does not know the key or when the kernel drops
it from the filter. A kernel that refuses the filter fails the test. The
test only needs the software match and does not run in the skip_sw pass.
A skip there would mark the whole script as skipped on every device that
offloads tc.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../selftests/net/forwarding/tc_flower.sh     | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/testing/selftests/net/forwarding/tc_flower.sh
index b58909a93112..f4d65108fab7 100755
--- a/tools/testing/selftests/net/forwarding/tc_flower.sh
+++ b/tools/testing/selftests/net/forwarding/tc_flower.sh
@@ -3,6 +3,7 @@
 
 ALL_TESTS="match_dst_mac_test match_src_mac_test match_dst_ip_test \
 	match_src_ip_test match_ip_flags_test match_pcp_test match_vlan_test \
+	match_gtpu_teid_test \
 	match_ip_tos_test match_indev_test match_ip_ttl_test
 	match_mpls_label_test \
 	match_mpls_tc_test match_mpls_bos_test match_mpls_ttl_test \
@@ -280,6 +281,72 @@ match_vlan_test()
 	log_test "VLAN match ($tcflags)"
 }
 
+match_gtpu_teid_test()
+{
+	RET=0
+
+	# The test only needs the software match
+	if [[ $tcflags == "skip_sw" ]]; then
+		return 0
+	fi
+
+	# An old tc does not know the key
+	tc filter add dev $h2 ingress flower help 2>&1 | grep -q gtpu_teid
+	if [[ $? -ne 0 ]]; then
+		log_test_skip "GTP-U TEID match ($tcflags)" "tc lacks the key"
+		return 0
+	fi
+
+	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
+		$tcflags ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 \
+		action drop
+	check_err $? "Refused a TEID filter"
+
+	# An old kernel accepts the filter and drops the key
+	tc filter show dev $h2 ingress pref 1 | grep -q gtpu_teid
+	if [[ $? -ne 0 && $RET -eq 0 ]]; then
+		tc filter del dev $h2 ingress protocol ip pref 1 handle 101 flower
+		log_test_skip "GTP-U TEID match ($tcflags)" \
+			"the kernel lacks the key"
+		return 0
+	fi
+
+	tc filter add dev $h2 ingress protocol ip pref 3 handle 103 flower \
+		$tcflags ip_proto udp gtpu_teid 300 action drop 2> /dev/null
+	check_fail $? "Accepted a TEID without UDP destination port 2152"
+	tc filter del dev $h2 ingress protocol ip pref 3 handle 103 flower \
+		2> /dev/null
+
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
+	# Same TEID in a GTP version 2 header
+	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
+		-t udp "sp=2152,dp=2152,p=48:ff:00:00:00:00:01:2c" -q
+
+	# G-PDU header with TEID 600
+	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
+		-t udp "sp=2152,dp=2152,p=30:ff:00:00:00:00:02:58" -q
+
+	tc_check_packets "dev $h2 ingress" 102 1
+	check_err $? "Did not receive the TEID outside the mask"
+
+	tc_check_packets "dev $h2 ingress" 101 1
+	check_err $? "Matched a TEID outside the mask or another GTP version"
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

