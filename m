Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502202;
	b=QW7b+Iv1l1VKjukOh3gt0aR67n8l47zbIebe5Eibxj98EwGAgLUFuh3tHWnWxAOQR72I
	 cl36j5HSpDDK9ZSYwYP1Ka1cvZ37GM+VGH0O0RbDGuhVGvlxz7441bcPSUTuwCGodaVdj
	 kGga1pMgaTL3IBM/3FqAfljF/58ZZhuV4+z3v9QWNOPGiQGLNbazBKI6ZZCtMG5vLWSRC
	 lWzWeIz1doM8apxeDBqdpNVG2HK4rVPJ2MuwRzeaw5+X/KfN1GupxSxaxRWyloBZCtdNH
	 HUP1S4rRWW1yLM01XDYm6Ee6yF3f2SE7Dk0DKh9VHxwBwDkIIkuuh7LTMG3QDaAg4Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502202;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E0yXxiYA5V+dmMycOKvAIp/vEv9GxVe1/KIvDjETYUc=;
	b=kOIvtb5lUxEcUr7TTQa9qjcPkUkk4EUhnUPEDJJrdDjdTsFLijA/487qrPoA2Z3vk9y/
	 Y0RTYwFG6VoNiCkfeQ0LxbrpXwPhdRqmoMJL26Hq2LgQgLLDolRqX1id0SR8MV8g+bg0j
	 +BFEzfNIXHJpQHuDM4gNsNHIZJd7CP+f9zGQT4tXZ8W9VDYXnQBNktZz+CbwR0lE7bFOD
	 kMpvJnnq7EVC3fyMQF6L9arhGyghAvmxHEKEUsbB81xeMr9Y80RriWHAgeky79kbjsq4/
	 RzCz+Lc7z71TvCUrgikcoLkk/PnhlhB3IXSGmCTG2VItWcSGGwAaN8ghuN1okRrwKNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=S27qlghj;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53267606A6B0;
	Thu, 17 Dec 2026 10:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53267606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=S27qlghj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797502200; bh=KFMw8z/yJH1GSNYeUpdAgsXynub/f0LFzBA/Ero0T4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S27qlghj6Y6IELWw8zhXIjuwPfxPN3glTmvvVfSwP7omu9MPTG3+XOzjL+hLikIag
	 ZslFFNtJ3EkuAdZAbctOqUBprHjGXwc4j/BpojH3DMqPAHSYhNrMAls7RzXVyyNLtK
	 3Rv6p6vFwcBO3ee8+Jp8Mk5Wubm68teZMoAGd3vkdftABuz/LG8TT6oII/WVd5Or93
	 EMVW1GA9Owt1ZO7kXNyvRDtPfXx0l7KhWVXcji5PvXgW4gcqSqziGrXhYyD+Bxeytw
	 SErPNDKWOQqza74ZVi0iiHaGmlbM89Pan/O+2mPabdglQyiT8kqYp4fZn5VV8iEOWG
	 anmkcKnQSqwOw==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id B024C44C01C2;
	Thu, 17 Dec 2026 11:09:59 +0100 (CET)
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
Subject: [PATCH net-next v6 5/7] selftests: forwarding: tc_flower: test the GTP-U TEID key
Date: Thu, 17 Dec 2026 11:09:49 +0100
Message-ID: <20261217100953.1155893-6-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217100953.1155893-1-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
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
TEID outside it. A second filter on a block holding zero proves that the
frame outside the first block reaches the device. A header with another
GTP version and a packet too short for a header must match neither. A
TEID without UDP destination port 2152 must be refused.

The test is skipped when tc does not know the key or when the kernel drops
it from the filter. A kernel that refuses the filter fails the test. The
test only needs the software match and does not run in the skip_sw pass.
A skip there would mark the whole script as skipped on every device that
offloads tc.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../selftests/net/forwarding/tc_flower.sh     | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/testing/selftests/net/forwarding/tc_flower.sh
index b58909a93112..24dbbce84275 100755
--- a/tools/testing/selftests/net/forwarding/tc_flower.sh
+++ b/tools/testing/selftests/net/forwarding/tc_flower.sh
@@ -3,6 +3,7 @@
 
 ALL_TESTS="match_dst_mac_test match_src_mac_test match_dst_ip_test \
 	match_src_ip_test match_ip_flags_test match_pcp_test match_vlan_test \
+	match_gtpu_teid_test \
 	match_ip_tos_test match_indev_test match_ip_ttl_test
 	match_mpls_label_test \
 	match_mpls_tc_test match_mpls_bos_test match_mpls_ttl_test \
@@ -280,6 +281,79 @@ match_vlan_test()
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
+		tc filter del dev $h2 ingress protocol ip pref 1 handle 101 \
+			flower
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
+	# A packet without a GTP-U header reads a TEID of zero
+	tc filter add dev $h2 ingress protocol ip pref 2 handle 102 flower \
+		$tcflags ip_proto udp dst_port 2152 gtpu_teid 0/0x100 \
+		action drop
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
+	# Too short for a GTP-U header. A port can pad it with zeros
+	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
+		-t udp "sp=2152,dp=2152,p=00:00:00:00" -q
+
+	# G-PDU header with TEID 600
+	$MZ $h1 -c 1 -a $h1mac -b $h2mac -A 192.0.2.1 -B 192.0.2.2 \
+		-t udp "sp=2152,dp=2152,p=30:ff:00:00:00:00:02:58" -q
+
+	tc_check_packets "dev $h2 ingress" 102 1
+	check_err $? "Did not match only TEID 600 on the second filter"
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

