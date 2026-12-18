Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=MKfy6rj7uHdVgwpfSiBm0xWcYFbsLSkKoxGH/OTy5rGGLtZ8O4g0pPFuWWb2Q+DnM8Ng
	 weugIhuB76pnGAFbK+xj9dRoF2EGO4bsmkOKZDtAAv/GNNHI/KX24PuBJCleKx/ujVN9q
	 mBgFqKzkfD84D9/E8b6RLtQ6jtXM3SAvDCapWpjEK7Qbs3zVT1+NN65FU6/L39+Tgl6tI
	 6cn4ifpG+KdOqQfvkHXYB47kqAJKtwhuoLP49GokjQlgeZKbu1f14pwQ7N2N6NgOdF7rZ
	 S1tC+NXIzIqjS/ktO0+085q6ZeZ8GYDAJaRvXxZrEAbhKZ+cUxLcW2RvvKI3dG7dusQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=qjAVM8bgNc/w27OGbV4KiQQ51GoF84TixS0D7DNExnEOaI8oj1Gc0rNJmI5BknwLkV7w
	 s5Zuzn1+kjSyLl1vVRdzi/cQpliV95dWSQ52u2EX5MsBi3/qk3waKpb/dwsd6jBF8dd2C
	 eXsrFPw9l9aB4kwLLbm7I4ATjCdJWR7gZI1U/AmtPK/ih57LROAfWsQBrLK08KFHoJ+/B
	 H+vSloMV0+QrnEhSCVEoB55vpYQP5hhIoQbs3QsbzIrk7GqJ8lojCVnVfOzlZy6Impezk
	 7xn58f8Mw9It96Wc+vBX+OpcMIpsWnMzJbvXyi06KCtHRy/gRe8Ktd/it3LQGXFagUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904EF606A332
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904EF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so345034266b.2
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=R3ZVvfnzO8qAdsDwYtQLOCKmepXLXuxppSujctg9C2vt4l+RGKkWKcx7DGZky1Vyk+
         u479fpcylMFOePyYaL6ouwEF5J+v5Fjk3tQBVrF8DjtmDSc9laUlrzMi8qaDPx3CK6N3
         C3q9gu/JyrmCa4n1iMTu5DA09mbMC3a97kAT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=XzWfr06IqICGJJV8mSIno7QVT1VefsaMEsz6X7kYukkvGxAcZrOcwhVVFCZ9Wpzw4O
         4kUjwa64zRs54tpYkBNjpY2nmY9Y8TS4ImvwjhSnBBNzs/5/IXiT0PjreRPLf+6LsoMx
         Xa0GnzPY0fAWUKsp3cruVTmGTEHIB79epTZz4T9NpfnGUobhgW116iQWi6xACX0VM3QA
         UhA/iu+bIG9E7WfQojqXazo7MeNtYqS0G+7NsAVWOwZnKrVEaxxjzduZT7o/SpN++qXr
         6AgZ51wxIaQDkrMSL3Z40UGI+cgq8s4exHAvbfRqb2dDQxOLbVdulse3LeQTOApHL9+f
         O6Sg==
X-Forwarded-Encrypted: i=1; AL+hErECUhfTBynX6vaeY8H8xGVaRbO1abQjJzoB/N19dtZ3AewkLZiDfp+06BuI7kn4ZKOFEpCyKPSxLA4R@vger.kernel.org
X-Gm-Message-State: AB4q+uF233jOqChHdg17xhmljfctg9dM40bRWnyJVQIl6p4e8NrlfXaN
	dgdCECj+eD38SFnApkLA9u9e9Juc0uvBehUj8EiHKU2r+wuLNr4lQxKZmacYaA3bXe8oRsdoesl
	zriZfKfM=
X-Gm-Gg: AZFdTZdFj5umQaY5Mm7ZO8c+vkL9V0xwS1l++947tQUYw2wpB8yOXlNObZ7k7cuCsAB
	j1S1kATB/6oseO2J/XPNzfN8PFojwl9hsYZc0D+UozT4ImmjivkCYzxuD/I4EA9ZNR+fZMD5K99
	1T0WGAOfBpg9sCiFeSCp/hZArvCRNTKQU/BCYwInWkhm4qniHei3uIrYtt+lj2Ut6fmQdn+ZefV
	VgnkhWkWv+mefwlqX9FzvRY7+S1LFZw8TozrexfToSAw1M8vwIa5r38a9HivqGa6+F0RyOa0Xgu
	9/3Eqhpm6QzRMDR97ziY12yYmkKDqPMDwjpunVZKqcHWLSbSDJR7ge7bf92LrP2Py5iif5a9Six
	us36O25hoIAf8qn7jYnVz214VSDbyJMc/BSz+VIwzl7yMUiGY7mOsTe8ImgOZR9e7eUdQdwW1S4
	JhJX5Xw5Fqn+3DsYe1hHJhro4oNJwhn1v0rZnWXAZoczggMf1/cI9GzoCIyWY46YclhcvSMSp/r
	wKFJj9VG87IQw4smQeN+r3ePVN1icCUIfdqtp9IKTRuZdJimri1mz+aTFTUBVjv1qE8bSJ1kdSZ
	nun0fFFWLdfnpctmP8aUivV9pPUTdc2e1ZeU2wHbjKwluDl6t+Edx4l4gvy5Hbku9fCtGklOdj9
	WKuZ386AwLyI7hB/F9ZEgLsYy
X-Received: by 2002:a17:907:3f92:b0:c55:e796:e1d0 with SMTP id a640c23a62f3a-c56bfb7318fmr240659066b.27.1797629075029;
        Fri, 18 Dec 2026 13:24:35 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm65771166b.32.2026.12.18.13.24.33
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso283067966b.0
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 13:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGdwffzJcGbMl3Wj4Zi0re4/ghqmshAqAaFxnYOb33nvz2dKGGd8aN0oReLdMf7QbnAs/nlzRpQtkm@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
