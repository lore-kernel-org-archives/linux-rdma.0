Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728346;
	b=suQ5SvwmJnj2h+Ez0Z6aMRJbsrMKiHsw9JWmItFSuSbOfnZha0AXs1y2Asx+wcILIQQ2
	 DPSGN6bOyiY2IB+iF2+Skn79p32QxHL7iJxaw5ixw0hZu52n8hCh9nnOr+1ZCs/4a7gvF
	 0hkzGNxQKLFB8m+5uai2dTm8voz+iRSshUV+m//TPiIhMp7hRRS1rBqsvcZdInj6PkzAV
	 C2t3siQd7dExLCNt5gE9A5wU1oHR7/gRz6uSmDZbnlIgq/HrYGA7Wd+tFrZGOwuE3T+ZN
	 IJ+0mwtMeH3oXzy683OdXeGrLyjXRRU20lWbCXwtT+J49/6i6z6IdzYGGfJJrdn8DUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728346;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=hlzZss+mBIuBFZvFevSieDZlSTNaXtfxxjqEA6OSh3F2L2mpzDrEG/bkf0QxTuprIHSc
	 +UUuDxTCUm/2IfaKl5zzT1D6aIQrXVFpcnbaFYXVhlHEbysyXaw14c7eH9IRwpks9BlS5
	 17bidFiP8x/bNV0xRgIuiRJmdXsau6mg2JsA6+tGYrwYZbwu36KMnUMgfUv5J8mbAKLvK
	 oKGm0mbkCo4EriuTXwCGdJuWmz5EB3SbeJbf5R4/AwA8LIVrx0FXmdF1WgzheCwWRJeFq
	 mBr2Ky06sp2oQ+ECGCyCcP92KCHUCIOVfAz3Rv7vCRLC1ijzTC8poXPWtRRSl0CIyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C78606A685
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 11:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C78606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57f046962e9so546383b6e.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 03:12:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728345; x=1797333145;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=QfcqRncntVFGVG4Clgpp1tOtvgjzQhj3kbElh+6d5fALVPRNY/gpFy8DKxdjuPBsPu
         ApUf8lpmIwUM6voQO4oJU1MA/6qjo2S8l7W6q8GK7BK0f7JDoucmcU0HxsIiahAjIIGE
         oN4fdBVbDfpnqLGOiaYmS5txRaVSOcm+pRpar8ZXM8UlYNi/kFbrVkN5JmbQTNgQC38S
         a5dFYfYmuEFtGrwVXbvkNwABdRo99pLsDsxLXV+krjAPYQBo+R86UhvpFsq/I0Jy+klg
         eCl2HaUcj7/FiP94oOG7AOaQBmO6g85QmBE7ki9qxWs2aqV+2DiT5IgT4am1I/8eyi0m
         yTkg==
X-Forwarded-Encrypted: i=1; AL+hErEkHu8uLcvrOGPkUrkLa156WybIziYiRZkrE9ktZZbTFhlBq27JnHXyMjJz/MptbbkC8mxkKLs7Y4eV@vger.kernel.org
X-Gm-Message-State: APuU4Z/luzk6RRjnOYI7Adrc6G40usXfIUcp1hXVHpr0KPG9E+GNbw62
	L+RR/L0uXQmfJNu8FPWOs+IKbBuk8EmQxrvIZBz9mAFIk20SHnwP7J2cIBi0qiK94X4rSf2IoR+
	NYTVP5ZFuxBdZWIkL0bRwycRChvwBJ6/0Vjg8liciz0jfk83ZzurGR20DMAI=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:19a7:b0:572:d0fb:ae5f with SMTP id
 5614622812f47-57f2073da90mr14888331b6e.22.1796728345569; Tue, 08 Dec 2026
 03:12:25 -0800 (PST)
Date: Tue, 08 Dec 2026 03:12:25 -0800
In-Reply-To: <6b169ca0.7375a9b9.1d867b.110b.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17e619.5bcce40b.3b9993.009f.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in rxe_receiver / skb_queue_tail
From: syzbot <syzbot+6399057c18cbdc3e3605@syzkaller.appspotmail.com>
To: jgg@ziepe.ca, kaixuan.li@ntu.edu.sg, leon@kernel.org, 
	linux-rdma@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com, zhangjiayi1014@gmail.com, 
	zyjzyj2000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.
