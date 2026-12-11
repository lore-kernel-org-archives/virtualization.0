Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018149;
	b=PoLIToRE93RcTdh8e1oV03kObyOQO+iqe+UbRF/5B7qB4YmMUR4BO6yP2O1BYr963nzi
	 Wkc+x8Qq7EBmw7dhRUZw7kgnXWg3NVI4+6OPnJ02svlQtggfZ5ba1xSen1lh+gxjiaVT7
	 aGslqmb4GpJsZDYA5a3N/6xliv0GR8Gp5IKGEBKMYvYNc7EEqy6cHSRYdLQtF0w8GPOfR
	 XWg80f7yDhFl/PRAFEr3PlKeMP2VYy6XnkkZB1uYl4tJBID57xxgao38FsIQlhd7P4CoB
	 8Map7Dv0PBvbAa9ZmGe+RZ9cVrsG4p/TxM6T0VOrayXlD0+Jk8QJRL3M72cHli9I1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
	b=RMF4rZZ/WNdrTaYnUtgmvaZgPdncG5fZz6ke4n3A12bcyhNR42v+/0B6/a4Zp+OH9zds
	 Q3OqguX1VxP3/MaAMhXE1T3evIUxfhFUshghsv8S5MLUymkr/58H/WDiP/2UBE+F6dQim
	 hKBqSIF3K6ivQ9ioYUgwnzzgKn3Y0tYHpbX4iwJWOcC+Q+f6jJ6FehiO+SndKjc3VlvWG
	 DcLHZfKbVettH331AG/bi7lMQC6bWbvdeylrsAenGXL53Fosi9XlRVx/YQGeOnysiWgir
	 pPvNVAkDumsTCMTmHNWj26pWPraBhPFPZuiSeXtHvAMtldxaTT7U8zJUIfA/dfrPXIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7JYB4xV;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1829606A690
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1829606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7JYB4xV
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso6267495e9.0
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018147; x=1797622947; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=U7JYB4xVm41Vwj2228Gaxn+VNQZKCSgdYqggOunXGMfgsFm3oK0qv4jw5Pj85n5Nj6
         2ieZPtCBqmMsuMn0x1TJOXEp+nZO2diOElGdMG4jeg4Tmsa4uM9uHp+iU4N6FYkkVoe4
         6YAiOrirp0pJuo90LXzKezzAblQoYMCXkFOzPYIdKpHWfFTSOZBtgZn4f4sNtOk8xa80
         iA6MKMB8lKZzU1Li6ygDJB0vt9IEdg+6Oiy+5z6HtdBT45Y7IXsG2mQLZRWADoAlfFt4
         LGqIxtghxBmVnyPtb4V82MxE+MjLEgDfTqWy4On6VRX4JIGQbFhYqDNWFMz+aBrqtXpt
         FTlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=isUQbNGTTNs3wlup3M7CyDmIfypMJnSUvp7NrCW9bXu2HXMUcdXbRD7Mtbc3cCg8Me
         wii1TDLEtDY+qtc5tAFRakmeTa5xyrjFe8vlygzuirbW9CxnlEv/FZNXszM5CYl1d71I
         i5U/gSjIaI9jIWzJD15KPttvaMV8RWpU3g0k46gt9sGj4E7mPrsgSjDgpl51k4Ari06v
         4Z0uTHBGeLQoAjRBfTeLpHdKq8TVJRdEToPsGveRoXJ9ZTPWs3dCyLIzlILA6qmS2eeo
         NdLT50Mve/njHfFuMZddqAWe+eucJyN7LqhhS0YSSWkIN7CDod3N9q8rS2M65FZZM+jI
         2Fuw==
X-Forwarded-Encrypted: i=1; AL+hErHSIy3CxEQzA+EajVb8irX/a6ekhfRTf6Xj3313FIJBsWtXvPFIsn4c5kxpRlYfu1pzRKjq+OX9dFIYpbbzig==@lists.linux.dev
X-Gm-Message-State: APuU4Z8/hzN9Rk78hMJgZzAeNEAro2+zI1H9fzqHKNJkKm7YtWJVUVx1
	xQOsb2V/a3l/EIpaO8163uIov3zN210BS0QtLy5Re0kCDrANyLg1wPuu
X-Gm-Gg: AZFdTZeDrOZSTufSqirKWKcMPl8vxu+kmAp3ixIMQuAZ/QkGsyt1ZEcj0uSDmTMprpM
	zsWxOWaChdZSyRaV5JabKAc6AlkV5aAX2cWffrT9h2upkJdxj8fQKBR/epmCJsaRw0LEcIkl+SQ
	eR6QICNTN6mt4VOO0irsAEr0KAzIbHil1suuqc1USTVveo0twDBDXZRmxBNekzKExNBLL+S0+Sw
	9UP3npzl4cP+jpS1pQvm1Mjp35f7y+EK4yg4d3ECEYHS7JIQwqPIrF2tE9OVxehl0QCG/qqjH2x
	vnbCpLDjlOigOxuj+cXYqxa9mx4H2HTBRoQL/Ti68tiStcOBidD72BTNADe2yqKpKcx8vQetfqs
	mODfOJ2sbdj94xIGIc6O0nmYHw8Rsj3aCTrVGuuj/lcYXFL6iJB2ZQ7GahMO8K6Qdw32GrO9LNJ
	1InnVNTnzE+kyc/iUMkDfhYvGZ1AUtL2JV+Qr0gFBWpY1f8QzLaMK+SuWHdmREhgPbthZOXGiNZ
	zSYpAt0G/ECSGuTdqhyo2qvOmt+xVdW/UJjKXDiCDr7mE5y+VFnrR4VHXy20kV5xyOkvVD4Gsea
	CS1iZLYZuOcBY5hoNTAYVUGfEW1RRuVJmA9h5sn7aDUJf7BFd0Oq5xppbdQTJ+DMLUjwvGxZ6Gi
	NCfJ9LPm6KI6GN8+ai5KO39X2U01Sosl0qOjGXfiN0/I2sZouafL4pL8hf2Bvv1wY0dsIqYKyJT
	Hc9Hys4EFfVRzTjcxXR2NJX0UNKdNI5XKIl1UFTZnqV2RWwrc33AbkDn/GPk8NZ0ls7Q==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr6880395e9.17.1797018147256;
        Fri, 11 Dec 2026 11:42:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:26 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:09 +0100
Subject: [RFC PATCH 3/3] Documentation: virtiofs: describe the connection
 inode watermark
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Document the two device attributes, the budget range, and how the
first mount selects a value. Explain how subsequent mounts share the
connection and how the live setting interacts with objects in use.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 Documentation/ABI/testing/sysfs-fs-virtiofs | 22 ++++++++++++++++++++++
 Documentation/filesystems/virtiofs.rst      | 27 +++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-fs-virtiofs b/Documentation/ABI/testing/sysfs-fs-virtiofs
index 4839dbce997e..fbe51a2ed3bf 100644
--- a/Documentation/ABI/testing/sysfs-fs-virtiofs
+++ b/Documentation/ABI/testing/sysfs-fs-virtiofs
@@ -9,3 +9,25 @@ Date:		Feb 2024
 Contact:	virtio-fs@lists.linux.dev
 Description:
 		Symlink to the virtio device that exports this filesystem.
+
+What:		/sys/fs/virtiofs/<n>/inodes
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RO] Number of live guest inode objects on the mounted
+		connection. Reads as 0 when the device is unmounted.
+
+What:		/sys/fs/virtiofs/<n>/inode_budget
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RW] Soft reclaim watermark for the mounted connection, in
+		guest inode objects. The range is 0 through 4294967295. Zero
+		disables budget-triggered reclaim and is the default.
+
+		The first mount takes its inode_budget= option or the value of
+		the inode_budget module parameter. A write updates the shared
+		connection and queues reclaim if its inode count exceeds the
+		new nonzero value. Inodes in use can keep the count above the
+		watermark. Reads return 0 and writes fail with ENODEV when
+		the device is unmounted. See Documentation/filesystems/virtiofs.rst.
diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/filesystems/virtiofs.rst
index fd4d2484e949..e0bb752d327b 100644
--- a/Documentation/filesystems/virtiofs.rst
+++ b/Documentation/filesystems/virtiofs.rst
@@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the same as the
 underlying filesystem of the directory that has been exported
 on the host.
 
+Inode budget
+~~~~~~~~~~~~
+
+A virtiofs server can retain host resources while the guest caches inodes.
+The guest can start reclaim even when guest memory is plentiful by choosing
+an inode watermark for the connection.
+
+The first mount can set the watermark with the ``inode_budget=<n>`` option.
+Otherwise it takes the current value of the ``inode_budget`` module parameter.
+Both accept unsigned 32-bit values. The default of zero disables this
+reclaim policy. For example::
+
+  mount -t virtiofs -o inode_budget=20000 myfs /mnt
+
+Allocation above a nonzero watermark schedules asynchronous reclaim of
+unused cache objects. A pass aims for one eighth below the watermark and
+backs off when the count stays high. Inodes in use remain live. A later
+lookup of a reclaimed inode can require another request to the server.
+
+Mounts that share a connection share this policy. A subsequent mount can
+omit the option or specify the connection's current value. An explicit
+conflicting value is rejected on a repeated mount or remount. To change
+the mounted connection, write
+the new value to ``/sys/fs/virtiofs/<n>/inode_budget``. The adjacent
+``inodes`` file reports the guest inode count with the policy enabled or
+disabled. The device's own resource use can be measured on the host.
+
 Internals
 =========
 Since the virtio-fs device uses the FUSE protocol for file system requests, the

-- 
2.48.1

