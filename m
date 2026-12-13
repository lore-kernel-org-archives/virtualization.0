Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181103;
	b=cHQI9rEsgg6EasF05vba40RJ/jc/mygKGmexehBOf/2ebCIQcFw7m8S9yRgCt3n+Q7jn
	 CFfoMKb+kfxtZ2ggawKftM8Eunt5529mnNGNIFNu4+qSC0H9rGgeftSArhJebAgp4tIJ8
	 ZVI0I6FR5ivVt4NjIMPoBqKdm4+bqpFBZrSzuSEGYfI+iZR0/8UXZDcU7tIKM/uc8AdNy
	 EjYu/4ZN3YYSgGfv9zq/PlYiraI4wtEMwCdJf5Tsyg4muwzFcqZ7TVKn2a57d2uNCVZwk
	 UYk6+7rbjfUKHsTncv0l1ANR4SyB+9pbU3WFwAI8/C3JdyMTcaO0WcwuQ3nD3ECUiog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aGCaC4CfoCRVut+B9R6u2/GiC5jR6hLXsfKWovWfKhQ=;
	b=bKMStcSakamcaLGdWW7Q+4U7UVBKqumaly2ZekvNpfl11O0UqC+WTNIFZfikvAPuuFkz
	 ibfixn54eClORQIazkWBcAqkHvK6M/f9DI5fYlCTozt4setczxZBaJhcyVMmEJIOfRBF4
	 CznmYSQoCBjjzOveIsxHdf3XiCxax+xTFYdWgkdUgKkA9S0EK9sIq96iptPgCuUASXcoR
	 xjv00uFj+kCQgz5FgnZVtU7KdAgns/AZLrkTuHGV6duPs3Q2zKDA3syzKVzuxqhOsHab6
	 yeK2q9VJIF7L+DrItfATGjD/Ez6Ymg5BrqRrUJjj/gZYNh07orWabXOvyvuiMfAXPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CktTy+1y;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9362C606A327
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 16:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9362C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CktTy+1y
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5369505e9.0
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 08:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181102; x=1797785902; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aGCaC4CfoCRVut+B9R6u2/GiC5jR6hLXsfKWovWfKhQ=;
        b=CktTy+1yZWJwp06bGdo0cBye/bzx3chx4C+Gh2tVUqcq9qrcntJL89BORDoUSEs6M5
         yAb0jFwLfYCPfkbx6ODeeBy5Ik66jEdCESJyfbgJ294pXKenpykf3ED7OxJ9zOk9Hxgy
         pe1pHHbW+gh+tHRIH8nvWLYSg+oufGywuXO/r0+DRqmOcDV5N5nkNuHoynv37DpkOwXJ
         JuPD6ezOMQh+Q9Altu+TXvlMKkajiJ/FMjblMlGNdj9Uk+5vwlyzuwfMC2Um8Jy2nJpb
         QN0UKCsyuUEZZtgD4HrN/dyWqVFi7WY5zaoaAai1eeErhoI7mOc6kIowiMB3Bvt1Jb1s
         Anmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181102; x=1797785902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGCaC4CfoCRVut+B9R6u2/GiC5jR6hLXsfKWovWfKhQ=;
        b=qu3yudzV2DKyxuY+zuNyjhKYTCT2uZzFYKhcYr17BcfWbCWp5s72YzALTHcpiDwOls
         kFSzC5EFw3PYpam0XRwDjuBq7cwez0IeaS++dOIb9ZIAze95XztpwSa57NZ4XbWJY5/1
         oJC/7wGS7DgFBuEDfuHa8K9FzI6a+GsP+EMtTZWuNs3YcQ3Q9RYNHmmVCdbjfHj4c80p
         esEuOWbzpPZSTYRS02BAlDuTT2ptwLMUzraN3y+gtt4vEPVkthet2j6yL15WEg+PFbtk
         IjnfvHnCWrg9McpQEbtZJFeVe6Xc399c7qNjxwtymqRZvRnNYojJTHtTu06vmtcJx71R
         wynQ==
X-Forwarded-Encrypted: i=1; AL+hErGo4tAI5iSW7tC046BmXhHOqiCuaAPohQWrscJ1aHUxaUrDkr5Qo5wvPOMVNO/cMoPxS217Wb9W8aXshkjoLQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z84PZ+sR1kYc1Q1tpayj+n7OX+vnbC3s8o1/Zj9qoabO9Z0PRrh
	0JVE7Uxxca7j2FQ8BlM31gjmIaHVVJ/9iJFii4eXXymYzyqs3QWv3dj8
X-Gm-Gg: AZFdTZfdgtKs+BwhhWMrcV7T0bvGG+AQ+U0ooLsh9OxD5YKoC070yMW9wJJsM/dr2sL
	iOjK8/dk//XKBIx2EELh73WJroguosjVhiC9TY9hDjtRRf8Gd5IGexgnIYCeTXeDx2Hz7h9xFuF
	FyulCXkJc8jwv3RjR13Bj1ROLljpZoYxp+TTkQ7E2Eu8S6AF6yH67g7flkN+6t1MbynNl+TqZJg
	X+ygws7kY7axtkAohsUicvXo8Ho/J8RpReZ3X6GzQI6nph6OuiAkaSbpnkeLgx6l2ZqKNUyAXY3
	nOmLkdDtc7fP8eO9lRLcOZUkIo7JsE9ZhPLIMJVqc4UIbuX7w0mQxNeez8OBqeqaMYb6tyATuza
	2yQdY2rZe+Au3HOgRw24RbfVWfEgHdEUukNykJCaB3ii06HEZeSdIo5KmxoHBqJYuQN3+rGb5jT
	sRUpo0iNaVrGG6J86+Gu0k3STgeqo2IY5yf+HbqMRiZzla+B7dTkGyaDn/i0vxwu0NszdZoL7pk
	09w1xw5JqQslL82i6aHVPFpG1lS31zHNPbtLnKde/2zAmmTIIPXkPMwDlY+FoPvXAbPV1oqt1lN
	UEm54mtaazAm29Zmu9mFxjBhj5w=
X-Received: by 2002:a05:600c:3488:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bc368bb5e0mr64529765e9.22.1797181101769;
        Sun, 13 Dec 2026 08:58:21 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm192797585e9.4.2026.12.13.08.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:21 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v4 0/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 13 Dec 2026 17:58:16 +0100
Message-ID: <20261213165818.8642-1-alessiomaroni0@gmail.com>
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
Content-Transfer-Encoding: 8bit

Add bitmap_empty_from() and bitmap_full_from() helpers to <linux/bitmap.h>
to check whether all bits in a specified range are clear or set.

Add selftests for the new helpers in lib/test_bitmap.c and use them in
virtio-mem to simplify subblock state checks.

Changes since v2:
- Rename the helpers to bitmap_empty_from() and bitmap_full_from(),
  following the naming feedback from Yury Norov.
- Use an explicit [start, end) range.
- Extend test coverage with boundary cases and an independent per-bit oracle.
- Update virtio-mem to use the new helpers.

Testing:
- make W=1 lib/test_bitmap.o
- make W=1 drivers/virtio/virtio_mem.o
- QEMU with CONFIG_TEST_BITMAP=y: all 457889 tests passed.

Alessio Maroni (2):
  bitmap: add bitmap_empty_from() and bitmap_full_from()
  virtio-mem: use bitmap_empty_from() and bitmap_full_from()

 drivers/virtio/virtio_mem.c | 11 +----
 include/linux/bitmap.h      | 51 ++++++++++++++++++++
 lib/test_bitmap.c           | 92 +++++++++++++++++++++++++++++++++++++
 3 files changed, 145 insertions(+), 9 deletions(-)

-- 
2.56.1

