Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881169;
	b=PU3BUlNMjhkWPGJDNTiFAoO2vV7Kufsv/cLdFG3U70qNDrKi+MxDn6svAyvQ77pte3Fv
	 N0nCeBQ4xTsiDoJa+0Yf2JzppWH/q8ed3IQtW0xZCoGB55DZBnxZkFIJoz2V0r8sO7zFM
	 3P+rsUEz66SducXjuA0vDfCnj4wVaZjzbal2Xyk4Q0kvPl5/4cDnEQ/hQAB0+wBplSoWZ
	 Nq8pnIIXAqLJdDlSQHMNk28odLeH5bFENDAzwK9MTuNj3DdDtIfCyCnXr0y8Bps6L7U1P
	 4UyHrOVbqzL2EjbmGV6Lu12C+aEX5NVH1j592XSSE2PQ5fO7gg1TPxyU8xBscRcRbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
	b=mmZEFZLb/0RbS70QEILRtpsmZSxL71iBGWBiRjbpqmYMCVAEfFUpqNS9t9jgelKPVi3r
	 h5+Yw1QSLggYMT+y8g9jPqjAybG+loH13m7U22GllQDc+/e/tLHMrFS/T/xyhoy/Q7mfA
	 xsnPlK/6YpjRtaPndtPCoL4bnLpMRPdJNDJaagLI8xwd2PD38OzbwtJ74jl9Na1uAOtV+
	 IypQiGeHmNoFlFraS8cnGn/3Eu4MCs+I79KD3gAG0j9Gqyl9i9uX5OaX6x0uysbz4hDU3
	 UFqr4u6GutdClDWydFf3novIvqXSAaNpPmAeY9ukvnQ3KLNHNr6lFW3a19ViekrAiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epHerZEu;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97848606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 19:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97848606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epHerZEu
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso565225e9.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881167; x=1798485967; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=epHerZEulaBisYgG53c9WVfGH3H7KwP+EKuV4HYS/W2pzz9eW4qjTcvFLyqGxQlA0a
         fXw0BsCCM6jDztL8EA+Yif9mzbfLY2WQFxxpZvuKBV8NgbKRgiPQSqCYzI5l9gwPBrMo
         aGj+tuQZWirkAYd3UXSC30kp4gFup6tuRblHILHdnHdUa3eqBOr5UcG9zpxjOrXzgLpt
         Qo/o7oPCIy52y5rzu80jROy/mGVy2jcVGQOzGJAZ3ixx6nHehGn09DXFdqLsoqbbRcOY
         XNhmWEupCD3vflYWIeGlWOLpqqWUTO/AxVlEB3TZt3KSW39OjKxBmuh1QDBex2c0riK2
         7sxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881167; x=1798485967;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=Oc9/NIeMxW/sjWY5qehsJjsAzajJhSOKC5zaeH/iPRqDnenc6ZZKWdzz6p3SOz5/ou
         W7g1/Kfo4KZ63ZpNYEUhhUiQweKef8aPAvlLHHRd9cxl19I09DSePmnqHADPL+6lweQt
         ND7G86/NLYQ1lFIy4ExI97lBepyNnbUueQgzjOVRsN9AtyHRWVzkWFD2VVXYsuksVu5q
         2Ffbw3F+WKSxbe5FMLM+hyP45mFnCHrMNJilrFmeIfEo+//Wt3O74FJpy+gY3oYWTzW/
         5TnQC0Uv8dVdKHeyCjmP2FDJbjCVxehT9B937RCSGGOhwfzZGENIabdDJPMh8sRUxhAV
         Dmfg==
X-Forwarded-Encrypted: i=1; AL+hErElvaXrP+mVEiPHPyknUTII6xwKjpvm7JjlDEiR6+y30qfl9/GP0FJcnjnPJvDigYr3X0o+TaJLrG7/kAOqNw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0JXJYjyS6u5dQRpIbJ/UuxppPU0JKmdQhpDXIm2XJtsPx086z
	BPlfUh+GMNjOFyboR7bD0zOX+55yIjjrH5ktQdrIreSHcEJm30+fxKEs
X-Gm-Gg: AZFdTZdNc6Pmguj3qRu6+cOGprt+JeNBXS9VSiAkO+Mzab4PasVOjQkD+CEUClrlPOO
	qgqfEAbSUFxZk6n7oMasKP3KBOc5cuyXtrIq6dfaSrmJmQXJdv7aqvOISvztEQbP6g4HYhc1Tm4
	3EP1LI6JVSEOfakpc97e//iVSmb+eRi8sLFSo7fNkdya746at+D1sS7ZJ6l8yd4tLTfldUDntAO
	TuN8JdUUJ1/WWAp+wTLqRqc0iflMMnr3DnvQ/t4CB8e/lUXjtZoWeatzHdh9/RJjoK/Epjv/oBW
	JN+17qMuI7l0Kfc1yNrXncQSzZFNuGuecb1KcLyVoFxN/Ecjy2wqLOTw0Njjkh2IpRiCiUAQk9O
	4wahfNRCOGq/Sy1KfPjQh0s4uPmEkMfM0rCpA3ISPyu4Nee/++yrtJB9W4xcja2jxRPoHTkB1QN
	brjw/vWK/n9czZ9MKoQXPOCHToWRInSFF+x/+SakUShp8UbOk5Zp8odDwe5JOv8xbEQ56vY5t4C
	RLzT1+E1c5UkUsZdKFZs1YRj4n1r1Pg6p2bakII674dAfcAE/ugY/iIv7Lxrff/jsHeL10/euGu
	X5JEeGvv5EMgYVxJfajSt+RZjZKYgjs3JQYDsMAeE+Yzvcj92YCyS06jcs/y+ibpJxvbEFARUDF
	dm4RiiCprb4KQzok0VRGf75HWtcnniyRP0hm/Ew==
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdb2569bacmr151022665e9.19.1797881166786;
        Mon, 21 Dec 2026 11:26:06 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm16381354f8f.28.2026.12.21.11.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:06 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH 0/1] drm/qxl: fix lost release ring notification in garbage collection 
Date: Mon, 21 Dec 2026 20:25:45 +0100
Message-ID: <20261221192552.2467945-1-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this patch, you must first apply the patch I created for a
previous qxl bug that prevents you from doing anything in the WM.

After fixing that bug, following an overload of the X terminals,
the system would freeze after a few seconds, displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

Before, I created patch for same issue, but different approach (ping
every 100ms to empty ring). I investigate deeply and find root cause.

I created this patch with the help of the AI claude.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: fix lost release ring notification in garbage collection

 drivers/gpu/drm/qxl/qxl_cmd.c | 64 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 27 deletions(-)

-- 
2.56.1

