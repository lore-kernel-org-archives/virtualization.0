Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745634;
	b=n4Y+nsgFQ9IES3x08Omtr1yNgDSA5PS9H3QAlyMFIXx8Cw4JJWUqoE5e5dT/ny4Wipjw
	 wSEIsFqsjb/2yVXSbyA4U/9kxvs9UHDyq+7juik9CC9JJNRDJgnUuD84DfzI3lBFWMki5
	 QSLalq73ai1bAOasEvhziKvEF1H6tVUH/SE2AlI391DQSBhnW40y32etEF1pInuXC/74t
	 f24a4c+NZIihGBHPMqyEFEpNnhRFSCZsv/fXARo7P6iHGlPv6y8NtlLqFlJJJPxjzE8LF
	 0+1Li9tgZb7THqbxMWVi+Pa5R2IvdMLM5WmjZiWWWY1obiDW2cQbBtWhBUypAL4VU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
	b=CoizUsJEjwN7Sc2c1DP0IcjRH6uYzci6GsPzwpDDYBiElU7RzhefOonONwhj9bAskcV8
	 1BBVpSOTSel8ev5zNoaiQQQUj18XnQpoajmsxuGgacR8cDFtrH+tT9pxr05zPNv9YOulP
	 m2yJFYRiShWP8CyVsGYj/AYyDpLa7grJKmBwzZzYUQXZc17oDZTkTWwAsJUWIqAnSF88r
	 bZHExAtAnoVhkj5RBD7FHDWEsue1g2v94G2eHRfYpy0UrOG19nwS9cjd0aK6wsN41t2eQ
	 ZYhRAL4D2W1Vq1IKf6uim8pqdGlswj+A3hKInNSihtSlHE1jWp52JhXKQDUPdu4wFdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQmxI1Ny;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF28606A685
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 19:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF28606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQmxI1Ny
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so3107508a91.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745633; x=1799350433; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=KQmxI1NyIJGo+Ka9HEc84c+Hpxgo14776Dtbm4dfqpEaQs833jUbEVfOWcSXyzuEgh
         8Bqi9fPcZ+98tdDAYgrYoy3Ebi9VTWjIJsENY7pgkL8rr40lvZ7I8pIsgi2JYaezEjGD
         ziEQ7DbIdzPbo3eWTBPVq3JJJoZtCMaBWcrf4OBc01YwzbDFTz+2f4tkT3r5zx8gL/tK
         U8b1Vyti8k2EPxlPZStf9FFOODTXaW3l3E5kL4O5kNG+82rqnVT6bGBRBTtGs5VQlLar
         Vj3qodW3IJlU+gFHhNSxdpN72BGdOVmKc8ARr2WAOnYiamhs2cahhV/5uICBW5qxlMms
         JHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745633; x=1799350433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=00wYC7NjVwn0d0Px8aQsNpZ0sg+2VDgZ/q/GnsS7NcTAhdC91MY5biK9mLRuNb8GAW
         MaqvBLHrwvLBQX6vzPEgPM8qlOOVFO609xFWBhtI/k99q025MeqbrTZHI239WtNktO2m
         QzHJhYoQ4LIEM9rCJZ/Fb9RXXZet1uSaBhVspM89pKcYkyU7F5OCqnEqxzz/Dbtq1wNg
         oHyf9tWyibsChwdkp9Us69HuZECeQAkFrOhO6g8t3xsPw6KJjWJNrwY8wRxcj5vvm7Z6
         X0HJKH9xPDMSzf8ofOC6J5nJGS7lNmZ+c2Hs6/ZQhiBTU27ThknNP+9gD91EWAMPLAR5
         D50g==
X-Forwarded-Encrypted: i=1; AL+hErHXxoz6wO3gY2HQLzBl8P07CFkc3t3rDJzeNEwISwR9luJkxl5qWWHumzAHklhEOSrP0tH3pMtwmuPk1RduRQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQLZhda/HD4NQAjVJkXXZe6HHtCXplEKp6Cfm5rUPSVw1nFSet
	hPAnQKh7rjWfAuCrMtzjjusrNt3qZHpJjpigfCzgoKiXZqLw+TABo/5/
X-Gm-Gg: AZFdTZerYjMVE9o9uQ13UrW14rI0aQfZ4HC76gZCxP1teG1uAkr47KRvyIwA3UUdcgZ
	71eZahcSrV7oK4jufAyPCYj1EpjlGwZhCTykxfXLs3FUuou5N3y8jwfSI3Md1s4HGW3AK58jooz
	fDaZrCmiLd8rnF0DJz7nL77yVfZUD3tragd50NNWOQUmIfgwbCX1yS/kXwvjzg6DkKTYXUSnLfJ
	ceuzq+OwMnjscoyO4hwIHf6Mq7drkn6jvySrEMfeWekfoCP3MWO4LIITmQ/kFFdYebTt5g9sOr/
	5AsvxtvnSUIwThABB2ioiVluWNGBDKgmpaOSbtUnudGiiYanNHWqoNKuBmhrztZYUYiisNcBxrf
	N4/sD6gKqhgOAyj6qbEftJiFGUnvnvl+jLYXyjCQwKBGbW3MZPzYfHxRcNDMiu7sDiLsWzhUaS8
	NMCNPylcahkksf67ycAEqsBwCy5oscTPsA3rYMwM6Kn0q/bVQY2sOVE1n0m9IDQnM+qUAGZePKY
	0QK5E1+tC8kOISOWOX5HF/5gOJu5sgYv62hUidCsCOyMxu+a/FWcz/I5v3c39okCEco9uQqEyLF
	fw+EJu+yXZ8mJu0t1/rHVDwlt8X8Vw0rXu+EYaADyjGQOSZ8iJ3cVmLV/fpHbFgwlPdA6ndhUJK
	KM7qAOB66
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id 98e67ed59e1d1-3bc78ca215fmr10947517a91.21.1798745632472;
        Thu, 31 Dec 2026 11:33:52 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm60595243a91.5.2026.12.31.11.33.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:33:51 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
Date: Fri,  1 Jan 2027 01:03:41 +0530
Message-ID: <20261231193341.8077-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(). There's no need to call its release()
first, an SS_UNCONNECTED socket never got connected so there's nothing to
shut down. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Suggested-by: Michal Luczaj <mhal@rbox.co>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
v2:
 - just call vsock_deassign_transport() in listen() instead of the full
   reset, no new helper (Michal)
v1: https://lore.kernel.org/netdev/20261230082915.47911-1-gargarnav2007@gmail.com/

Tested on mainline with KASAN and lockdep, using a small fake G2H transport
that copies struct hvsock and hv_sock's init/connect. It still crashes
without the patch and is clean with it, and vsock_test over loopback
passes. I saw the original hang on a real Hyper-V guest (Azure), but
haven't run the fix there.

 net/vmw_vsock/af_vsock.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980f4..d755c3361 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1989,6 +1989,11 @@ static int vsock_listen(struct socket *sock, int backlog)
 
 	vsk = vsock_sk(sk);
 
+	/* If a transport is inherited from a failed connect(), drop it.
+	 * No point invoking transport->release() for unconnected sockets.
+	 */
+	vsock_deassign_transport(vsk);
+
 	if (!vsock_addr_bound(&vsk->local_addr)) {
 		err = -EINVAL;
 		goto out;
-- 
2.50.1 (Apple Git-155)

