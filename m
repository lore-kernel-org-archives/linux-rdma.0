Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798892462;
	b=hlkAGLY2ioMLi5SYvi9K3vuG26jQndHBmbVf4jHKjAHr65eYZ4Ie4SGaJqZrlrcOegK1
	 87rE2NhmLlMNyeNdgLAfZnEEjLYh1RGM1MMVlfA48jrI4o7zJR7ZBklVlRdtNigAQ2n29
	 qOSHHKwjNtKNx8XJbiUXAK5+lmqHIbNpv2nz9Eiq8cCV0pDZWfeBy6lQ6ktdOsqgnimo4
	 FhsKFJFWwHvw0acvVixhrb70w33aDDoHrrQUIYMDwepAS2J9ho5wcV1bikxD6ff43aM+d
	 iKVi/JM5oxfRQLL+jAON3bIqm3/gd3oMkVQLZwDakz7MWUF6Km0YJyMFijGR36EA/mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
	b=Zp9MM1Yr7isc4+DuebAUIy0pQ5cQvDn7ti/sKTu6NeXTxyecrcLCG4VeN07WgOKHhV8z
	 SiUw8nnqAnV3F1x5C617ymp7GeU3LfpXg4oho6pM341OtjPs1Kyn8FbRpL61IrlU05cGD
	 aaYYEyTHRhyccrtzK2pClhBQUH0y7v+kHq01QgdR+yXgqiEML93F5dYBVo5Dxup4/bpko
	 aZRtBXkHz87mrDxQeLXDTbAFvbS/T1aeEwZYPhOGXGrPmW4VfyCXH9+mTicjRoPJQ8Jk6
	 kfsc/cokyECJXPRtq/R/BFFRnbyc3MrbEwguo66RRnHaGLupMoLIMruoe3Qlk/HcXmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kernelhacking.com;
	spf=none smtp.mailfrom=kernelhacking.com;
	dkim=pass header.d=kernelhacking-com.20260707.gappssmtp.com header.i=@kernelhacking-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D0l0enKE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AE9606A684
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 12:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AE9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kernelhacking.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kernelhacking.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelhacking-com.20260707.gappssmtp.com header.i=@kernelhacking-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D0l0enKE
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5603d476bc8so106898651cf.1
        for <linux-rdma@vger.kernel.org>; Sat, 02 Jan 2027 04:20:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798892456; cv=none;
        d=google.com; s=arc-20260327;
        b=Eqf4gqmCuFfkdCAZN8KZc7yW6KLqZMVaYS/mI4xd+oemy6/ZagbLvz6ZEFB1umKORL
         Vc4mE5P+jFhzJNc46w3PJ2PzjIIKTME55C51Ya/1zz/lhAK3+ID8KooDGu+fzCF0Z8E1
         uNXZXP+Fwb1gDYlGedFJcv+/9ugZ4gvusuyqDqxk4/iFCUDr7q93QJzpcVM4s7WDp3Ai
         3ypKzIBsvgNmwm42JW2PUkq50qgRKNPzM7mNupK1FrIxsX6P/S7J0dKHVzsC+qTR8suX
         hdJqfpCqJbobmtWJ3lKBxtFrDL7GzI2KxPXvXEWNsg4HQn3TS0BKX4B9KLfn3w94Ajcd
         tunA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
        fh=qfycYPW18xwDS3Jj/zqeAoY3Pok6Mc8f8Yh3bBQGmRw=;
        b=Cj61zJZR3iyHZ6SVMh1d8MEpWRN0Axv31YkCc2nrIhH/kbaulHK7TTjHEgS4UqfL72
         3bB5WNOxv8vp9D0mBfxXmhgMxlQeMmwRmzWjJmVCyyTrkJMh7+6LFxXXfgcKyublZyNd
         Ts2BQxFHX3Z7MfQoRUHiX1VmiYZg036MwcYt/iNT1UFCVcS38KfDjglXbF615y2zrE9B
         VyoiJoWgjvJeBUGB6LxcAnluwbdumlZXh78KOTnBWSMx+olLgvho9tHg7fQ/7tuUGEqw
         QlmByxQmFsZo9nJ/LR+u83ZHvG+Zn1yjeW1vwVYbWPb3d3kSTlm+O6Li7Y0eEJf5hEJN
         5kKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelhacking-com.20260707.gappssmtp.com; s=20260707; t=1798892456; x=1799497256; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
        b=D0l0enKEJ/tOD8iirehbfevKao5EvKv5BLxmNNpSq8tjXyN/Y9FhEyqxVncBTCGZvu
         mdQFK06HXA4qiIEjv59kqplt+pCOLgA1wWmAiliNA7zN77ITHpBaRJsRMQGR3U69qy41
         6ZaU0A4wk9xqIm4hkMKL1Cb8OS6Rz2fxJGWRnbPf5s0Kxq/c3fs0NLoAg44qNmxv+inz
         jnyuhcvXcT7x40zHR9jWLNeUcYvpHAKAiFfO6IUj714S6r8WTxt4l/TnJBtTgBFZdFO4
         1C7fR2Ft8FB9pkJRjK0dLbvpyVFQQ78JR5A8py908eBo4A02/QHBTimyslTpO+9fFWge
         7KwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892456; x=1799497256;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YoCZVmw1N+PobYaVjU/oWQZrybH6Itf+IZal90468J8=;
        b=0t7/6caHrFDqqltXtOF1pAiZSwboAPZpA9jn8N/U5reglFBwi3ls9++WCrCkj4r9Ly
         CTl9Tj6nYMAE80vQWK3wZ2UjQMBj8Z4RCsEPbFIS2DwJF4EWu35bUEM5sOrmlOvgVYZH
         j0H7XbkncoQ7eZmzwBg570Ku4Xj/cXUbBfCEqyvWaC9htrQqVqTckv2d/NZOmtF3ruKE
         C6Osy5WopBPJOFUhmbDJyEh0xwAGbjHVkfImB9v1H6BYeRpfGv0ooaTVQT0ZOgRNVgC2
         se7s62yFszS/WKwXt9wbxktlUyQ42lW0VMzpVUqDHEgOqeMH/opfoqCGatPB6/20pFVN
         9GyA==
X-Forwarded-Encrypted: i=1; AL+hErGSkFzBPjfvuIsWdNgyon3RfS4OhYjAFbV/cxvFSm2UI9Gc1hUnd/efFYomNeqdPk3prPij/vAKvWqo@vger.kernel.org
X-Gm-Message-State: AB4q+uHvglnOOOEkHZFJ1Oi9WSergcNt0JdH6BKJUmcIocXPtiLH2m+0
	VZl9Kn7HSY6KNvEhEIqlh46jYQ0wJ6uZJL7h6UaTDHbOeWZew3COVn5xGVo8kxC/9XNdOstZYxI
	+LS5GaCvEt4DWVSeJTswySq+2KOeCukzUicBh+wJ/Sg==
X-Gm-Gg: AZFdTZcECCoWhfM/yyO5Cq5ZHiPoA2gjzev9tvJnzFDI1CUE/pkfgVpVj5Up77aQkHQ
	gML5WXorHK+KVC8wul7qf/QuRdh2RexY4ZoXlXyz7IuHrWsyX/6NYOT92MSir8QEU6dkxBLHOfJ
	sqqoxLIz6O5MdhZvftmVKj6h8vTEnlrm9sTM8OLQi750yiE/y3i/7PfqZp3w64x6fs4jgOxXECb
	5sHCUowQjfRDGAMiJIMpvFAzt8d6XnM5c37StNCwaWBnScyfbTAVU1ajyrBjdUK7lPE63RMpnN8
	XcUOpLirGK8IR0M1kGRx+ycz9dV7klJMxn3KHNPocRatqweZiyo+NB+f/c1kGzkz7BPU84TRU9P
	qZrYWNWzreIkJJQi8ba+ntlj5Tr8PJyWeaRhGptjBMcYgpqnTOW61jZFlMGSARaxe5l/juATnlN
	kBAIT21LVDdAFYDqkSkhDaW9Ai4fZV2OoA70Yef+gUMVq4Y2wqw/Q595JS5khg0k0jeCYAHUDKe
	N6sjnBPVD3fJvKt1gps
X-Received: by 2002:a05:622a:5cf:b0:562:4c33:d4a4 with SMTP id
 d75a77b69052e-5624c33d63amr225980561cf.1.1798892456069; Sat, 02 Jan 2027
 04:20:56 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rodrigo Branco <rodrigo@kernelhacking.com>
Date: Sat, 2 Jan 2027 09:20:45 -0300
X-Gm-Features: Aa3M54q1E3oTLR2N8oI121dfuH2QoAEJ4riSEhxayfIT9GpOpKezmi9lIdFnzIM
Message-ID: <CAL6-1qVMrDoxYE6O2ZhofDQK4MZ3NyJNZZPb9_jRhDEBd=2TxQ@mail.gmail.com>
Subject: [PATCH net] net/rds: prevent potential spectre v1 gadget in rds_set_transport()
To: achender@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Content-Type: text/plain; charset="UTF-8"

rds_set_transport() copies t_type from user space and checks it
against RDS_TRANS_COUNT. rds_trans_get() then uses it as an index into
transports[] and rds_trans_modules[]. If the CPU mispredicts the
check, both arrays can be read out of bounds speculatively, and the
value read
from transports[] is dereferenced.

Any user who can open an RDS socket can reach this code.

Harden t_type with array_index_nospec() after the check, which covers
both arrays.

In a user space model of this code on an Intel Xeon, the dereference
never ran before the check was resolved. Build tested on x86-64.

Fixes: d97dac54bf83 ("net/rds: Add setsockopt support for SO_RDS_TRANSPORT")
---
net/rds/af_rds.c | 2 ++
1 file changed, 2 insertions(+)

diff --git a/net/rds/af_rds.c b/net/rds/af_rds.c
index 021ce6830..b869dce7a 100644
--- a/net/rds/af_rds.c
+++ b/net/rds/af_rds.c
@@ -36,6 +36,7 @@
#include <linux/gfp.h>
#include <linux/in.h>
#include <linux/ipv6.h>
+#include <linux/nospec.h>
#include <linux/poll.h>
#include <linux/uio.h>
#include <net/sock.h>
@@ -384,6 +385,7 @@ static int rds_set_transport(struct net *net,
struct rds_sock *rs,

if (t_type < 0 || t_type >= RDS_TRANS_COUNT)
return -EINVAL;
+ t_type = array_index_nospec(t_type, RDS_TRANS_COUNT);

/* RDS/IB is restricted to the initial network namespace */
if (t_type != RDS_TRANS_TCP && !net_eq(net, &init_net))

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
