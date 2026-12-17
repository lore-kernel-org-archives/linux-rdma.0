Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551302;
	b=S1uQ0HKfvNm/9z2L5qm90Av/cXgUTQwXonCBqjazOdSSao49dPxZnYXgvTRJYi1sllXr
	 RwFI6ghrQTXTA45N3FjqW+NqZDrHEvk4jBmL091k78AeLbMd303Up6hv2PXhsxCIfWCFG
	 a+KnHUDjgs5ZDSpMn3SDk23uLJ4cgO995aFPP8CyMc+HxZLaLhIPSfLdhecyfpw7zXSFm
	 PDiQJFpqvwU6iBr7Dtx1Oj5SjC8x0YHT/zIQI4FvdfUzMsOtPEWsO3nyjM9aMVcvdAwge
	 CmndvYyIMd9s0uhzKfXTMc18rr6c+E6MNOsa2QxSKODWqLCOr7ctfbx8vGu3TTCFGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=LUaqJJnuOU7Qb0yFk/+d8WnF66isPUrGHbIQ8hpaw2w=;
	b=RDrrBIM3q2Z2toMrQ2dd1tnnwZI8PWQHgVrekVXSIul7Im8KY9J0goptMkbmsv6TLLpf
	 ug6n0+AKwVOqoffxmUTw6obxE1KA6EegCVXEfzo8GeUzHsA0g6xxlrR+aVglMf/NxfFLL
	 hVD3m7eHC7bUfYIb/6ThYGKZJcyEsAvA/xJ7YRt5WCHrX5UX82Kj36n3pvyXTF0+JrFZm
	 /+eelYOWCW8poQJcGnJdXSksDnDgFoabcCYf3ECeBFGZLKLEAAckOAZw99KAZI5tzmZfx
	 7A+aiWKeAPeSQh4oNqqXugfaOUVHz27vaoBtsjqHNRhwGOxfyH9zpvuh6OUweN9yFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jDUA37cQ;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C08A606A6B7;
	Thu, 17 Dec 2026 23:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C08A606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jDUA37cQ
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMU8n450724;
	Thu, 17 Dec 2026 15:48:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=LUaqJJnuOU7Qb0yFk/+d8WnF66isPUrGHbIQ8
	hpaw2w=; b=jDUA37cQ2TWQcqwSPrnQD4fy57E3FAii2De4rvF5+62xjAAJatOr3
	Gz3lVw8aKBlH2FolZQo6uv7ZlK8NFRaV1mBOzZQ8Srpqoat+eGSC+vRUmT6Rd+ql
	uzGHGQnFCaT1Eti7+n5lLVUE1nc20ty8rgvLI8B9Er6vjJUGfNhGmPdaxxdQl16i
	jpzREP0WwdDL3a7uB4Q+H8FVdz6rcGAqkUrfkPTZwIVFhfx6gJIm6diObKCsyDbc
	5CKl4OKSfliPP+OAHnpP+5gbPzgPRZ/Glek72AN0uo+CwBivhpiHttSGVq49Aiut
	DaHrX+z/faElopE+4whoAAS6jVPgTahsQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmcncdkc1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:59 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::238a) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:59 +0000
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
        Kuniyuki Iwashima <kuniyu@google.com>,
        =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
        Qingfang
 Deng <qingfang.deng@linux.dev>,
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
        Alexandre Cassen <acassen@corp.free.fr>
Subject: [PATCH net-next v5 11/12] selftests: drv-net: psp: test socket-less associations
Date: Thu, 17 Dec 2026 15:47:17 -0800
Message-ID: <20261217234735.3362754-11-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXzcADmOl3oeUU
 5hzJ6MdDOtCS7CO9A7JpnSR+POkCFqKMcmozA7LXcGomhz0F+KkP2tyQRyD0DN0nV4Shojk0Zkc
 TvxZLENbcrWBMPnyflR/CAiCKgES0koz4b6kuWYZbRoVdnZx+QGRtoJ76vajW4RU3vNJV4uVw2g
 WE0Y34owrYyF5vI//hZ4uSXCrh7ri/PfrNkDuCc6qEPfKlDvFJxSzZkvZ5KmBA9Iv03MGZ7NXvE
 yjuBsdBNpDUvnVSNsZ/EgWuzlt5+YRZhlU/uTR0/q1MeQQB1Cl6Wo3ygUKy7Yq81y+L1sTHskz1
 OmTelSsKcVKKmsk/AoIj4FtzOwLDFOm6vBdujsv1hk7qjCfmdYfUMUX2GNo2cMuHwYLP3ItG4qM
 MNYvQ8qbMTHwTM1qTLs4A0P7hNaGxW5DsDKKs2Kz1yi/VYXS+ZWndw4xv5mm1NPJ+0MkM05y7GE
 +2GsNGvIzO8YvmWt5CQ==
X-Proofpoint-GUID: N4EuD-h37rtDQSDSI8-59VFW-EOcTZqV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX/zmhUxgYGvFz
 2cpDsk07EndYolv+tnhVRRNek8j3Hyzl/JtJHZonjqGPfoY6hrXhfnTc28j6cb69bAPSuZnxpPz
 32x6K35nUor4E3sl9uRjRXhT9paZpTo=
X-Proofpoint-ORIG-GUID: N4EuD-h37rtDQSDSI8-59VFW-EOcTZqV
X-Authority-Analysis: v=2.4 cv=GfaCDgXL c=1 sm=1 tr=0 ts=6b2474b0 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=kkcUborcUVj0H7zxAXTl:22 a=VabnemYjAAAA:8 a=BXZmcRn5WBKURdvvFbsA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Test the netlink commands of socket-less PSP, on netdevsim or a PSP
capable device:

  assoc_sockless_basic      rx-spi-alloc returns an SPI and key and the
                            key rotations, and keeps no state; assoc-add
                            adds a Tx association, which assoc-get
                            reports, without its key; assoc-del deletes
                            it
  assoc_sockless_rotations  rx-spi-alloc reports each key rotation, and
                            Tx associations don't become stale
  assoc_sockless_bad        a PSP device which doesn't exist, a key of
                            the wrong size for the version, and a missing
                            key are rejected

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 tools/testing/selftests/drivers/net/psp.py | 112 +++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/psp.py b/tools/testing/selftests/drivers/net/psp.py
index 36645b06c996..5a39fc911270 100755
--- a/tools/testing/selftests/drivers/net/psp.py
+++ b/tools/testing/selftests/drivers/net/psp.py
@@ -1636,6 +1636,118 @@ def _setup_psp_attributes(cfg):
 
 
 
+#
+# Socket-less associations
+#
+
+def _assoc_del(cfg, assoc_id):
+    """ Delete a socket-less assoc, unless the test already did """
+    try:
+        cfg.pspnl.assoc_del({"id": assoc_id})
+    except NlError as e:
+        if e.nl_msg.error != -errno.ENOENT:
+            raise
+
+
+def _sockless_assocs(cfg, version=0):
+    """ Allocate an Rx SPI and add a Tx assoc with its key """
+    rx = cfg.pspnl.rx_spi_alloc({"dev-id": cfg.psp_dev_id,
+                                 "version": version})
+    tx = cfg.pspnl.assoc_add({"dev-id": cfg.psp_dev_id,
+                              "version": version,
+                              "tx-key": rx['rx-key']})
+    defer(_assoc_del, cfg, tx['id'])
+    return rx, tx
+
+
+def assoc_sockless_basic(cfg):
+    """ Test socket-less Rx SPIs and Tx associations """
+    _init_psp_dev(cfg)
+    _require_version(cfg, 0)
+
+    before = [x['id'] for x in cfg.pspnl.assoc_get({}, dump=True)]
+    rx, tx = _sockless_assocs(cfg)
+    ksft_eq(rx['dev-id'], cfg.psp_dev_id)
+    ksft_gt(rx['rx-key']['spi'], 0)
+    ksft_eq(len(rx['rx-key']['key']), 16)
+    ksft_eq(rx['key-rotations'], _get_stat(cfg, 'key-rotations'))
+    ksft_eq(tx['dev-id'], cfg.psp_dev_id)
+    # The kernel keeps no state for an Rx SPI: only the Tx assoc is new
+    ids = [x['id'] for x in cfg.pspnl.assoc_get({}, dump=True)]
+    ksft_eq(sorted(ids), sorted(before + [tx['id']]))
+
+    # Only the SPI is ever reported, never the key
+    version = cfg.pspnl.consts["version"].entries_by_val[0].name
+    assoc = cfg.pspnl.assoc_get({"id": tx['id']})
+    ksft_eq(assoc['dev-id'], cfg.psp_dev_id)
+    ksft_eq(assoc['version'], version)
+    ksft_eq(assoc['tx-key'], {'spi': rx['rx-key']['spi']})
+    ksft_true('rx-key' not in assoc)
+
+    cfg.pspnl.assoc_del({"id": tx['id']})
+    with ksft_raises(NlError) as cm:
+        cfg.pspnl.assoc_get({"id": tx['id']})
+    ksft_eq(cm.exception.nl_msg.error, -errno.ENOENT)
+    with ksft_raises(NlError) as cm:
+        cfg.pspnl.assoc_del({"id": tx['id']})
+    ksft_eq(cm.exception.nl_msg.error, -errno.ENOENT)
+
+
+def assoc_sockless_rotations(cfg):
+    """ Test rx-spi-alloc reports the key rotations, Tx assocs survive them """
+    _init_psp_dev(cfg)
+    _require_version(cfg, 0)
+
+    # Make the associations left by earlier tests (e.g. of time-wait
+    # sockets) stale, so that stale-events only counts ours below
+    for _ in range(2):
+        cfg.pspnl.key_rotate({"id": cfg.psp_dev_id})
+
+    rx, tx = _sockless_assocs(cfg)
+    rotations = _get_stat(cfg, 'key-rotations')
+    stales = _get_stat(cfg, 'stale-events')
+    ksft_eq(rx['key-rotations'], rotations)
+    for i in range(2):
+        cfg.pspnl.key_rotate({"id": cfg.psp_dev_id})
+        new = cfg.pspnl.rx_spi_alloc({"dev-id": cfg.psp_dev_id,
+                                      "version": 0})
+        ksft_eq(new['key-rotations'], rotations + i + 1)
+    # A Tx assoc holds the peer's key, which the device key rotation
+    # doesn't affect: it doesn't become stale
+    ksft_eq(_get_stat(cfg, 'stale-events'), stales)
+    assoc = cfg.pspnl.assoc_get({"id": tx['id']})
+    ksft_eq(assoc['tx-key'], {'spi': rx['rx-key']['spi']})
+
+
+def assoc_sockless_bad(cfg):
+    """ Test socket-less associations with bad arguments """
+    _init_psp_dev(cfg)
+    _require_version(cfg, 0)
+
+    # PSP device IDs are 16 bit: this one can't exist
+    with ksft_raises(NlError) as cm:
+        cfg.pspnl.rx_spi_alloc({"dev-id": cfg.psp_dev_id + 1234567,
+                                "version": 0})
+    ksft_eq(cm.exception.nl_msg.error, -errno.ENODEV)
+
+    with ksft_raises(NlError) as cm:
+        cfg.pspnl.assoc_add({"dev-id": cfg.psp_dev_id + 1234567,
+                             "version": 0,
+                             "tx-key": {"spi": 1, "key": b'\0' * 16}})
+    ksft_eq(cm.exception.nl_msg.error, -errno.ENODEV)
+
+    # Key of the wrong size for the version
+    with ksft_raises(NlError) as cm:
+        cfg.pspnl.assoc_add({"dev-id": cfg.psp_dev_id,
+                             "version": 0,
+                             "tx-key": {"spi": 1, "key": b'\0' * 32}})
+    ksft_eq(cm.exception.nl_msg.error, -errno.EINVAL)
+
+    with ksft_raises(NlError) as cm:
+        cfg.pspnl.assoc_add({"dev-id": cfg.psp_dev_id, "version": 0})
+    ksft_eq(cm.exception.nl_msg.error, -errno.EINVAL)
+
+
 def main() -> None:
     """ Ksft boiler plate main """
 
-- 
2.53.1-Meta

