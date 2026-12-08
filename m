Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733234;
	b=y4aHfFNt90rfRKrUYznvxtbrAfsyJ4DgcQGtNo0ucET8kqpk2aN0DSrUvzV3Exvl1MZI
	 FIj+f+WViUv9PAMw5/bkXtDcQbunhOVkOtaJIgFMdCBRXVEpg7crmFzrON2hhZvnSWgjL
	 B3OQtQdCQvlg990m6Ftk/mH9q/EuTjCJU/kGs8vptoVssXsYOFtvUDxBIKtlZotQUBlJj
	 pLl14Ekh6LLnNGQzIn9LY/+i4ya8ZAU4o5BoDYqCn2vRU1CZacs57U51xmwdIb9pO3wqP
	 vcCFTAKLOwO2hYm0c3gMtskS3v3KVIaags38RF/VdW0Jt8gNtA6bNyinviltU77ZkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733234;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=vB0jjrieSmDoYoONKRpVh25EQFkJMevZMaFsElDnjII=;
	b=sV0an6sPCvFGZmEAEiVswaGkE1NKwgdgFZGvY6WRMQN4ZX36oLPdn9OkUz2THGQnOlfx
	 ReHHiCVsn+yxwv7XUteo2ydHS2ak3LYrdKn3aO6osufm9butVtdqevNgBciofZDZ784P6
	 RzDeTrDdjj3HqBDJ82GFDShbU4Q89HS45jEv+Ohj1SQClNgsPHnAun8gSUbDWO2lm4oIq
	 6CZd+V19dzxmOY01pnphcLJRz1uUQUu9kAhuvOsJRxj7ykm2CjQJ372J1EQlwE5OHVFjb
	 cbC9TBmgdHDNESW7kSARQVmGZlpAsg8UijufuGT41nEylnhL1KzSA8qnnA/43eX/9dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BF1606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 12:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57489477aabso4647433b6e.1
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 04:33:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733232; x=1797338032;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vB0jjrieSmDoYoONKRpVh25EQFkJMevZMaFsElDnjII=;
        b=tQ7PPjonYgWn62wPm5c6vBdt87X1qG+XP7dbdZT+qqFLkzKz03lajw8iIktS5116zU
         LblvIE5SmhAqPO4xSAcm55e6BLR6OHvg5uJ0k23uLeCs9lkxCex+Jk60bskg/skadjc3
         WdIS3xvphmGPdGnfwudoUGy2YlOfoFSYIa0a68mybFTQrwkIo8XoqZDcsDcG6RZ0nRr8
         jETxoAnXDALzTRjfiXw9H1Hs545MYmRHGDownZuADotzNO1pSHeqFEci2nLQKwr3i3GQ
         Jw8T1DIs9ozPGyZQY+I/VBYUBl/KLqMLUcVtgAvwFRubSXUtz8HobcvtPyUucDcdMYvt
         JLag==
X-Forwarded-Encrypted: i=1; AL+hErEtNlDMTHYXh3c6XfcDLddSNuUwXYHlABOtrbZY4b8bTv7Megl4QS3fXuAPFiwlxjYoFDPuP/FivqESSHBl0A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9KVt5MDecr1uWdhEi0lLezmJ3gWpJuag++QI6r7tkwkBMPXnik
	P3sO3eI3EjVEdrmoHkrBObmFFcmPwTUy36/5Mj1yTyFI/hDpvJKiKPOlfQdUudUKtMuNPjIyzKg
	PZueB5rWUoVirgT/i3H6GkfoLDZudq2ihIzlEzPH8UG2u3LQ71/POss1Df+E=
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c118:b0:571:c073:748e with SMTP id
 5614622812f47-57f20406192mr13083897b6e.3.1796733232485; Tue, 08 Dec 2026
 04:33:52 -0800 (PST)
Date: Tue, 08 Dec 2026 04:33:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17f930.f374d554.853e3.0010.GAE@google.com>
Subject: [syzbot] Monthly virt report (Dec 2026)
From: syzbot <syzbot+list3c2a3ef425ae7a34db1f@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	virtualization@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello virt maintainers/developers,

This is a 31-day syzbot report for the virt subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/virt

During the period, 0 new issues were detected and 0 were fixed.
In total, 4 issues are still open and 68 have already been fixed.
There are also 3 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 123     Yes   WARNING in virtio_gpu_free_object
                  https://syzkaller.appspot.com/bug?extid=3590d97d8a586fa955c2
<2> 4151    Yes   INFO: rcu detected stall in do_idle
                  https://syzkaller.appspot.com/bug?extid=385468161961cee80c31
<3> 8       No    BUG: soft lockup in mac80211_hwsim_beacon (3)
                  https://syzkaller.appspot.com/bug?extid=a009aa73657fb9a84de5

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
