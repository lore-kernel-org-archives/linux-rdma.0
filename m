Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137270;
	b=XYknX0iMQDay6SZbNl0aGrFVoaAME62Ucz0bTWiSxy77ne7ZLXX3D4shfnoVP5Rk/6HU
	 ACRclGuCIt+y7JuSboYHCQatCvrT6vjmyQ7Im/iNzxQ5SRMsj5eHVlFE7kMM5+8WkW2N7
	 eSXDLaE4YU6D8YrDrsgFhTWM6ze+ofqSgJJPOnJesdDXDCQfqjs5+lTpb2XLhgV4IT6qe
	 UW/Pq0fzJeCxiIJ21oFVRVIiU+wnSUBjgK7/gas6vgmIEpHMeaQZkFcUnNdGlvbTA0KHR
	 s8CUSGFiE3zyZMT6JFG9ZkebNqBGo5HybwQKw34ooDXHbw7NkqyEWNTQvN9gwGcNlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
	b=ut95aocCtDhhmRca/A7fdXR+cQtkFzKe99fr8aPVTUoOT7Yp1pUl6WoVI235qArv8Fs4
	 HJ+gjPi//H4cT4dzgCzYoYXvHhM3+etyTBzK333SYXJTSxfRG8rRyXv1LjquXk942EZr6
	 /urPPALdw5L/tX+MlmrdD9PWvy+llEP9E5N7STCSX6jX1DkOlD80kXyucuUOhDTKqqiGo
	 AT9OppD2zzmb25wpyrb56H5Bn0uctDiu80RoJTyuHb8XltLH+92Bojc1Cfo9zHWNIpy3q
	 sFFByEc5pcYnTvB9pJIeIXaZFqBtkzNgKpWRTu2G3HHoPfSTtVJKD8kAZKvh7xJ/DUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLkOuGtr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6862E606A320
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 15:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6862E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLkOuGtr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6497914f8f.0
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 07:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137269; x=1796742069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
        b=yLkOuGtr7xsBcXN0MPoeLNaZmBhecJM2jqzguqfpuegMAeiDl9JioaarwO6/XBLlkH
         PecZqtV71W+PNU9gJuFU8JU7i7isSmsrZzfmZpOqVRV8ZaLGZi/fOnl6rjtMUrpwukmT
         MGgD3y7gw2pSoE1sxO77b6kUchSK2s7MwgKP5Hui3tbi1OmDcb/5JpCkBF//TNMIeG4C
         WGVefCGfOr44r2ZIQH9gsjUp+3879+YSgBpVgzA1n4VbFjFfFZr84RWm/JoV98K16IrV
         Ka8vuZBQsE0mYuX/l6ZJUP59pBetSIjuOKsNTBdjVK6ltfSHYjzUwBAM5lpDqtX9NLXK
         gvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137269; x=1796742069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnGYTZ2rI4DPUcsS/o22Ks69353RI5bOyNETQUEm1MA=;
        b=pIprpAmL0SrCl2WhpaG33Pfgk783Xr5h5WHGnUi743yCigpC8xlEtYpslCq3TtAoAG
         8nmw4D4OKbjNJn02/POjb8mg1KW2INeAevIE1CRqqx887zUKWBf/rCoQeKllsuCQtR1c
         6aB4aInKE/Rs2EJTEYxFUazgkyU8PD1ezfhmQ6hSwrhgX0v+c0/ufYIoib6sP5NaQ8W6
         OQA+l4agreSfP9o5Gml2gQWuC0SDLt/3K6vgVyQUVYpMYJZhxUwOgpBdk+w2RGam9R0i
         jG9Ml2SDS6AcUOkotJPAoKZJbAXzuhAK21WeTf44mAPRe7hGZGI7iwJfZUZAiFSFKBAO
         bT5w==
X-Forwarded-Encrypted: i=1; AL+hErEwgBmsKmtRL0sUFMsCz5XBPRr6mHUtQB/Htu73C+H4wqhNXfluAr9FzQcp4Uvigd1V7Pjmn7t50dlO@vger.kernel.org
X-Gm-Message-State: APuU4Z+BgEj8xI2M+b1mF3gSJq8Z6bTdBojUIL7s5/5vIQlknwTgQN+o
	WXRG/E5qnP/3MYzfhIZhKXdPXiCYh6fnxicgoXOc0kfZuPBlEHNFkvbV
X-Gm-Gg: AZFdTZfT4nBjbIwqJzXkrwVoxAJK44mznMYvod9nwJHAVRGoAS1cd9AhGsMEGL9qi2v
	D867MLBDXTNWD2cJFEbffyhCt+d0QcFluqIRqBlT+lP4BSv1ibWoqPQrOd8Dz8jgtSgipBOAtq6
	W8IbKZg3novmlK8y3+RTaZ9ygTM8F79e8mMG+9EmYa8JVi1lWoEFyUGJXzfzD9V0fTtHppCKSrn
	vC2t5G84EVK4LXDsKHcU/475Eq9NNv5gDRd1hkRiTL1zcjJlkse7kYuyq6MXMN4M2JIboCQTZfx
	F4HoFS9MeBn1XLP7BSobpes81q/dXMis/lUBbGYKEzLfgwNGVJksEdKECwZWTp2edOShjnVw/QI
	yivzTSgfgRyg2odMtyfsEAfGp2ge2BXxvq10kBfd7Y9Ufb22KItkYliM5EbnT/3rOTMSCGTHKz3
	AXhyqynimk2oZenALbnT/izc2xkJ4MvVvh4p2zhoGEKUwkXaqNWn0VuQ5BWkpKz22+uKWbeLO25
	U0abljbG4ikpKhpYybyptpvSCmwQBq+MuAlb/mFtZQ+ingTl8b2xv/E80vnqMwniYMphYaskBxO
	ofF7iQ5oZ5RgdFDbAoEKSun3JLm2ppDOLEH7pdI=
X-Received: by 2002:a05:600c:1c28:b0:4bb:867b:f0f0 with SMTP id 5b1f17b1804b1-4bb88810708mr809181075e9.15.1796137268310;
        Tue, 01 Dec 2026 07:01:08 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm954355915e9.6.2026.12.01.07.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:01:07 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	Mike Marciniszyn <mike.marciniszyn@cornelisnetworks.com>,
	Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Doug Ledford <dledford@redhat.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	"Michael N. Henry" <michael.n.henry@intel.com>,
	"Michael J. Ruhl" <michael.j.ruhl@intel.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyan Xu <getshell@seu.edu.cn>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 5.10] RDMA/hfi1: shut down the trap timer before unregistering
Date: Tue,  1 Dec 2026 18:00:53 +0300
Message-ID: <20261201150054.510414-1-alexevgmart@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Hongyan Xu <getshell@seu.edu.cn>

commit a1c9d476c2316685f85fffb6450ad88d01836357 upstream.

MAD processing arms a trap timer embedded in each hfi1_ibport. Device
unregistration does not stop the timer, so its callback can run after
the port and its containing hfi1_devdata have been released.

Shut down every port timer before unregistering the IB device. The
shutdown form also prevents a concurrent path from rearming the timer.

Fixes: bf90aadd630c ("IB/hfi1: Send MAD traps until repressed")
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Link: https://patch.msgid.link/20260928134151.1213-1-getshell@seu.edu.cn
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for CVE-2026-139571
 drivers/infiniband/hw/hfi1/verbs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/hfi1/verbs.c b/drivers/infiniband/hw/hfi1/verbs.c
index 693922df3543..06cb57da73b2 100644
--- a/drivers/infiniband/hw/hfi1/verbs.c
+++ b/drivers/infiniband/hw/hfi1/verbs.c
@@ -1950,6 +1950,10 @@ int hfi1_register_ib_device(struct hfi1_devdata *dd)
 void hfi1_unregister_ib_device(struct hfi1_devdata *dd)
 {
 	struct hfi1_ibdev *dev = &dd->verbs_dev;
+	int i;
+
+	for (i = 0; i < dd->num_pports; i++)
+		del_timer_sync(&dd->pport[i].ibport_data.rvp.trap_timer);
 
 	hfi1_verbs_unregister_sysfs(dd);
 
-- 
2.43.0
