Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683687;
	b=p7HutywonCUkJUbTri2RwmO+sreEVpPMEOFtiiVqgpn/e8ijUorKtnrx1SCQtM3SSKN+
	 hQYesszsbFldDT/c6xDAJuR6YiO1IZ52s+i8OCK0pQWB3Mg2k9O9dZhWBAjsfEegTwes/
	 pQRrCA3t+l6e8enuZCHeYoHT82SWj+RwjnedHi3pL2RFs/jm+2YQWF8MEz8W9v280kMek
	 YrQ+C8Nb6Yl1XjvkWhTOufMinAbAKjqJSxR2joWE3/eyvDPDcr3QSLoZhpTKNSJGr3myL
	 y+r+IjeB3SlUEqpbkR7848/lZF9lGKRPKBVb87rwQ3hMo7g+Nx3Lt2eVyq6PlZ1iCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=2PKRbT7VEXI5Mt1AtuQ+AMz9JnbKHbraUaFvxgmsWho=;
	b=GHq3K8T+pJD/lbjgaN6MU+nw9t6TFzDzaVmZJ6HGcqQxDQvUkLmjnou7gS4EwQBG0f5v
	 KR0lRLCvZXCjVeJG4NnBGl9xXQOzhC2lXu1mhZD9CyolmnBh4myQIUwBbfzEchLWQg5AY
	 HfcHREt0A9cVAKQUXlN8M6+TqnTpNLaLnMNQVbg8JbdZHy6dyu+eQon+GtA4YTawgByg5
	 1wiCWmfZnCpd/QF76KwxIL3icetc1P14yOwZeZ7Kt03Bz7IUGog010R9dbsSm5fMZWb1I
	 +78I1co1+gvT3xRAZHCXDz5ED4kpWo6kMYVzIp1gR1cIgmj6Jmba+RUZ6po5UkElL3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=QjhTN6VQ;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A590B60A2622;
	Mon,  7 Dec 2026 22:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A590B60A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=QjhTN6VQ
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVoSK4179330;
	Mon, 7 Dec 2026 14:48:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=2PKRbT7VEXI5Mt1AtuQ+AMz9JnbKHbraUaFvx
	gmsWho=; b=QjhTN6VQ/FBJKHpo1IwPZ4HZta7YtJONlLO3mCG19xyMu23j5/sHo
	Dyg2XkbUXLhOfr5pOdGSj06QcFTZwDOnXUucqwmCV6oMflg8HFR1vU4izUjHH324
	9RnzOJAUiVi5pUAiG2m7DZbqXOlS5LrIBsdRGqi/O0mXBhz+k7Vp5KyNsVZgPvlP
	7n6olvvmDmoDQLTkL38GYP5yTEC9Tl+6zHTIo+5U6H0+M7ZsCumqTIOBHFCLIGjN
	MxgurOTtwQLsyQT6AJd/HP4mL3Xdoy5Csj9WfzzWDiqagsGFJxWL9Qmvi2gUEwSU
	Yu1ZDCbKo3c7Q207CXAhLmAFr4lWIxqBQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd52nsuwq-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:48:05 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:48:03 +0000
From: Todd Freed <toddfreed@meta.com>
To: <netdev@vger.kernel.org>
CC: "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?=
	<bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu
	<cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed
	<saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan
	<tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, <bpf@vger.kernel.org>,
        =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?=
	<ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu
 Baerts <matttbe@kernel.org>,
        David Ahern <dsahern@kernel.org>,
        =?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu
	<hangbin.liu@linux.dev>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann
	<daniel@iogearbox.net>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman
	<eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai
 Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis
	<emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        John
 Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Alexandre Cassen <acassen@corp.free.fr>
Subject: [PATCH net-next v4 11/13] selftests: tc-testing: run dependsOn probes outside the test namespace
Date: Mon, 7 Dec 2026 14:47:24 -0800
Message-ID: <20261207224731.1740952-12-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207224731.1740952-1-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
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
Content-Type: text/plain
X-Proofpoint-GUID: LqOyD6KwbIo1fXiqzkx3HYwE-0O9Lxpj
X-Proofpoint-ORIG-GUID: LqOyD6KwbIo1fXiqzkx3HYwE-0O9Lxpj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX5tG/SEtgR4YG
 uxb5SHKO873awnD/qm8TOTnUp6b7p/Qq2imcTDsYzxsEfvAPRMJFwyGjBUMq/UmPkfoKzY/Ccod
 nTNplM6W79DdpHzWR3gT7a5SrxqXkDM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX7Vm/m33vZZhQ
 WYOuo30wmdH/u3/r5U74QCmPI2vdpWFILshk9tqpBFZ4SXNmebIoAdzmq8pTa4t08Dfhq1GBelm
 gL1AgIkXX1+rhDTUu6UbmNW/ZIUU5WIXzEnaJcR7uwTb9C1wVD8rpNOTmcVvwykYZMse2oxHq++
 tlUAOONXcnQdA+s4O83NOv9ioDnIfAIWxtUUutLqPxlLT7wmbLEreoLY3OyUi4BPxxy70LCpn2T
 bx9GFy0apSodeB87roPJP/SdMMLDIq0bESqjwvPU/2KkZSD7lFQsZUBfBkh+4+WqfEsja9MCF86
 vH6/BBstbj/Iybgb+63lPV/cuBxQK+nM5TD045xOXeGhgqQTZUWK5vhFhonkSQ0C78TlvcKZo+R
 nmCDRyE6yY2Y/+ukd8hK6u+v8cn5GkDvsnmddUDYNYwkPNOnjOrikwH0wcI4822L3TIkZAZum1S
 Eg0H+TJXG+nx2R+ZLyg==
X-Authority-Analysis: v=2.4 cv=S7hMU4sP c=1 sm=1 tr=0 ts=6b1737a5 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VabnemYjAAAA:8 a=7jxZtbZcB_hSaDhoKfsA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

A test's dependsOn probe runs as an execute stage command, but before
the test's namespace is created. nsPlugin prefixes the command with
"ip netns exec tcut", which makes it fail. The tests which require
nsPlugin and probe tc's help output are therefore skipped currently:
the mirred blockid tests and the tunnel_key nofrag test.

Probes are meant to check what tc and the kernel support, not anything
in the test's namespace. Run them as their own stage ("probe"), which
makes them run in the base namespace. Add the stage to the README, and
say in AddingTestCases.txt that dependsOn runs in the base namespace.

Fixes: 98cfbe4234a4 ("selftests/tc-testing: localize test resources")
Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 tools/testing/selftests/tc-testing/README                     | 1 +
 tools/testing/selftests/tc-testing/TdcPlugin.py               | 2 ++
 .../selftests/tc-testing/creating-plugins/AddingPlugins.txt   | 1 +
 .../tc-testing/creating-testcases/AddingTestCases.txt         | 4 +++-
 tools/testing/selftests/tc-testing/tdc.py                     | 2 +-
 5 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/tc-testing/README b/tools/testing/selftests/tc-testing/README
index fc8e858ff119..430ac0bf68ab 100644
--- a/tools/testing/selftests/tc-testing/README
+++ b/tools/testing/selftests/tc-testing/README
@@ -168,6 +168,7 @@ of the command.
 The stages are identified by the following strings:
 
   - pre  (pre-suite)
+  - probe (dependsOn, before setup)
   - setup
   - command
   - verify
diff --git a/tools/testing/selftests/tc-testing/TdcPlugin.py b/tools/testing/selftests/tc-testing/TdcPlugin.py
index aae85ce4f776..e15237851df3 100644
--- a/tools/testing/selftests/tc-testing/TdcPlugin.py
+++ b/tools/testing/selftests/tc-testing/TdcPlugin.py
@@ -47,6 +47,8 @@ class TdcPlugin:
 
         # if stage == 'pre':
         #     pass
+        # elif stage == 'probe':
+        #     pass
         # elif stage == 'setup':
         #     pass
         # elif stage == 'execute':
diff --git a/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt b/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt
index c18f88d09360..cdb6f5f2c5e9 100644
--- a/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt
+++ b/tools/testing/selftests/tc-testing/creating-plugins/AddingPlugins.txt
@@ -75,6 +75,7 @@ execution.
 The stages are represented by the following strings:
 
     'pre'
+    'probe'
     'setup'
     'command'
     'verify'
diff --git a/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt b/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt
index ff956d8c99c5..c61f2e2020e0 100644
--- a/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt
+++ b/tools/testing/selftests/tc-testing/creating-testcases/AddingTestCases.txt
@@ -39,7 +39,9 @@ skip:         A completely optional key, if the corresponding value is "yes"
               marked as skipped. This key can be placed anywhere inside the
               test case at the top level.
 dependsOn:    Same as 'skip', but the value is executed as a command. The test
-              is skipped when the command returns non-zero.
+              is skipped when the command returns non-zero. The command runs
+              in the base namespace, before setup, so it can't use the test's
+              devices.
 category:     A list of single-word descriptions covering what the command
               under test is testing. Example: filter, actions, u32, gact, etc.
 setup:        The list of commands required to ensure the command under test
diff --git a/tools/testing/selftests/tc-testing/tdc.py b/tools/testing/selftests/tc-testing/tdc.py
index 511d66c36a2a..541caf984519 100755
--- a/tools/testing/selftests/tc-testing/tdc.py
+++ b/tools/testing/selftests/tc-testing/tdc.py
@@ -399,7 +399,7 @@ def run_one_test(pm, args, index, tidx):
     if 'dependsOn' in tidx:
         if (args.verbose > 0):
             print('probe command for test skip')
-        (p, procout) = exec_cmd(tidx, args, pm, 'execute', tidx['dependsOn'])
+        (p, procout) = exec_cmd(tidx, args, pm, 'probe', tidx['dependsOn'])
         if p:
             if (p.returncode != 0):
                 res = TestResult(tidx['id'], tidx['name'])
-- 
2.53.1-Meta

