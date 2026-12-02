Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186025;
	b=cWe09G1bFjRvHnJzYF3pP0StigUF1lElLU/87XKZ5WxQPdax+Z/r8cLIEB1AD0brvzW4
	 Z6WatB0355AZLrfbQIdXRMyjIAY63Rq007kKQmcVFEEjfwoMfQADtrFsNXnqgJ2oQLM+u
	 6wW0G4fiz2jlS11dwFr0f0xKx7ho/FDpt2vqNbyF35fEItuwpXyMl8af0Dirn0Dm5szdX
	 2m64Gn5sa2UrZ2tiTLT3vIB0WFW9zZa6Tljnf2savzYvh6pBLOtLB7g7BR4iZyJ1zVTFm
	 BLd60+DeQ1wcZAmz1Ye4rggnVh+2pr48EaiK/PY9l6/euDCRUkUutJyEHpvzWsn87yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186025;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=e1tjhHuB3ISgwYRhVu/smjBOsQqRrDGIzkN6ZBUSryY=;
	b=R50qseZE2r4X3xbxdwyQg6oGFFucLtc5vsxthuAjstBi51RWtYx2EQI6Gx4XxTsMOjt5
	 lswGKXDsOnRA2PRvx7lIo2MTVy+6WXN2y++6//uNowN/fX6tQaYlEI4YuV4ItVPD/VefU
	 8GeymYJyn1mfFUDwVhMdwjNxdlBIUM++3EXuCXF6gPInCOelGfMDxOh4WMh+Zd0VEmVrV
	 rbIjDUiT4ch9xnQWmOIBodBwmelYppWQHTfTlfDIa3JWQZJFgSpQDl1CkkBHptt/Slr+q
	 XzGLZS/iRmKQePKAyMG41m/fbGNBFz99L12uxE28puKm/aKptN8GgpszlbrZanYyH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7C2606A322
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 04:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8628955a085so12335086a34.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 20:33:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186024; x=1796790824;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1tjhHuB3ISgwYRhVu/smjBOsQqRrDGIzkN6ZBUSryY=;
        b=PjPAhwAUhFaZ1l2RBzIg0FbDYU2X0YNr19/TBVfqc0Ptqa0ucOKSkNIHCA+rxKds1Q
         OUaMhRQN7fTyWWyK7evTZXjHstnTkob5iZgNh7g8j8WhKDuQ/1KtJbt6ZPfWpN1jvFXv
         SqqujZRl3ezZKA2J6J+COxc+L3Dsn7S6A+Pn9va/Xe23HG0Q9WxwsStp75bzUNIzWyAA
         PH3ZmdBmraSLvj3Cez8lbaKXLiBhPPMpt/7ZDPuWSMBkQ9sTsfzXo2B/NfO6vm/zfsHL
         Zbepw00lBnh1FxmEabVrIGki0osd9On/buP0/OncdFG/7rtCh+G8Usw1CG23VX18Ejaf
         rBWA==
X-Forwarded-Encrypted: i=1; AL+hErGGI516sAmGaZjp9FaSO9rL8h8Yxtjvksp820D6WhNmwb6FquAT51DD1OSrSyrjsBl/YHDGzKS/dIiK@vger.kernel.org
X-Gm-Message-State: APuU4Z81Id4QR+3Kcpuj1g8i0d+djDTbD0YWOmKlSfmgPpl89EldrNGU
	m1Z7U3XfzqwOUXMT0QDt9cMlOmk7g2KIhGjg4LQ+P3ixLtfo+SeAGX7iAjpa0+3IhV2b34kBUjn
	xtPj4qaTiTH+WsPKocGX1stTfgIyKWjzpz1xIwvbUkGBkRm4LRS0D3/uPx2c=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a7:b0:571:846e:6f06 with SMTP id
 5614622812f47-57a0a60f070mr41382534b6e.21.1796186023973; Tue, 01 Dec 2026
 20:33:43 -0800 (PST)
Date: Tue, 01 Dec 2026 20:33:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0f9fa7.8e3793c5.1bab8b.1367.GAE@google.com>
Subject: [syzbot] Monthly rdma report (Dec 2026)
From: syzbot <syzbot+list90bcab8547e95d5fc34f@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello rdma maintainers/developers,

This is a 31-day syzbot report for the rdma subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/rdma

During the period, 0 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 76 have already been fixed.
There are also 3 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 1698    Yes   WARNING in rxe_pool_cleanup
                  https://syzkaller.appspot.com/bug?extid=221e213bf17f17e0d6cd
<2> 523     No    INFO: task hung in rdma_dev_exit_net (6)
                  https://syzkaller.appspot.com/bug?extid=3658758f38a2f0f062e7
<3> 242     Yes   INFO: task hung in add_one_compat_dev (3)
                  https://syzkaller.appspot.com/bug?extid=6dee15fdb0606ef7b6ba

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
