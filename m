Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885658;
	b=n1lXBa4usvBed2eHyPnnlyixrue57UDVFRtveVRa7IFooUy4dbd8TbzckWUPhc+UmJJ7
	 8+QUUCxwzot3aAOQEUqPb999wnwsuLO0fLVh0kcf9bSanVvY7M95w7v6kfOeVZanbSg6X
	 ORXTacp+u14UO3ZK2s/BeG6ozEhUL4kGuj1VRlFAKl/qhtzngdTymOeGRWULoRZKis38w
	 5eYyu6AQ40O8RukUmgjgByuLRLCZWUz1tFwBRbZ0O4R1WW3I0RlJI6XdqWoQqSAk2Ognj
	 WYkz70klOGWzPgBWMR0hDWdqv2TesWMENzd7nuqjIw+LF9F+jXN1xL7+/1nPc6b7JNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
	b=kqJrAkOUy5bUOutuUc6cFqkgA++sJ/C1zCnq3CrXY3NyjeU3gaw8JHZe8npTpTJ0YFyI
	 2GqrshUaqb/QM+YjQWpb536oqjkpBcj3bZVIYXYeeArH3AphzzJKEwRP2b4IuJBe7ELU3
	 EiVixmOX/d6iFVG/YQXoBBI5fYSr9tvqTKt5t43WJHDcQ3HviC7TzfMlI9JQRzjuvKYNr
	 ZsAhyqNXMoNZBYsSUz7f3nJHMXajGY8vVxGcks8gTah/amg20N6/Ig+SNE822sZpwFHDt
	 Na4r+APc2sBUKO57D3d6hPtReAJbzDtsFnTUlADkEAgk/nbvzLsrCrgH2CSHle9WkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ju66b9wp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE238606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 20:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE238606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ju66b9wp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so1356425e9.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 12:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797885656; x=1798490456; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=Ju66b9wpS8xhVFelj29G6UuF622xVHkW/wS8EAuI4g27zGw8I9fYSqX/MKWH4WixQF
         31o18q1krEao8hVve1366A1/sexVVjkTAhwiqcD1A2M/eb1zHrvQy8WBHvjAHN2E2cwf
         Ko7QMEG5yEeOmD6xlH/BW97ALcZEIbaizfpHpKEIdPCaWgx5ksANGNwF84CdhW81FO9I
         UUZFSNoYMGfs0w4q4cCQLZpim3i9p8MzUtnBZQQtqjnDnDmzgFs0Oi+kOzPFEG1PcmCV
         mR1Ndd3/6bIaTrIS3G81Ilz156B8jA9MsAYU8RGiUioFat+UEvYUphPDKWBZJKuahGMK
         uPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885656; x=1798490456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=ZqWjMTYQEpIf09oYexBjkYIDA9ISnw82mYbxQnBkxRNITjwjXgwHbqRAkhqyJRvzzT
         0DKRs5Dt+XaZFxdZ7HOZP9Wnxrdln5eMrl6J/aKUJa8/TGc9XQdj3yFdP+giZZoALyd6
         JthuTntCUOn8hCggrKvYBar0TzH1FXdxDncu7p4mjX79VwiQ3HAO9XdIGIpPT57tKmsj
         VSHuitMrcCfrOlZTscDLdjnurEfjusksO4rtsZ20FSOMRMwFOMeaJzej4XcJExa6oEsO
         RFAoEeSzpbjB0DgddjmLeHRXLA+BpwCB3sDnlMNr/Zf3C/MHLLY2Y109q4zTBFoObsbo
         RoyQ==
X-Forwarded-Encrypted: i=1; AL+hErHf/mfvljwam+l0zbR82WHUiHeSIYhpfsVDinHoa2eBZTg4Pe5nIC/w5u2+azZJpLyaTvyv9rzQL5YU6+pv5w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpDiS3tcSHKWdn4VlPxK5Pf3wEwR6nQGEz/I2Q5AGZ7vyMGuD4
	RrdPUYSLj3ImAaRBzXoo4EVtxIqAFOA7k6swj8yGWLjqzzR3o4QYWMWb
X-Gm-Gg: AZFdTZeXZtWG+W+I1r1uIJRvl2wA3l4lHykA5li3PNjGXlTnxKhu0WybO3mYBukW5DV
	hhlvdBq/dcRzLtKFamV+iscykjpgSuh3siFDMSKtAFL3tROYvXjFRLEUcgjmJ85XVxgww1A9EY1
	3YahOPr4Q0rJBmK7SNgaoBzNvsEXMquDp2Tk4XYUsh3h4tMdyWvaE1u7d0t1pA33Pvy6Ne/GJCU
	6UPxmuF0atvr8mz9u2DUAokbs90Kfzu9C5EI1XIZSGf0b4SaJtMSgXXIAtBQDGKSYEVn5Tq++5l
	yrij3f3yQVcj3RpApR3I4sXGxEvUkSo//E3Q6FfjZwzOn2wOVu+3joAURh8GFkWnt9WHJTokb3j
	RUElrJ/vtRxpdyhT7Dk/Vw7n8JhLuRzvyv+Ng0y6FiMuRhxOelV5yBTtEMo8QI25mp7QtxVDhbR
	4gYYIRioFC2Uq+nFVp9bog6iWrMaj8dGj4yH7a4QnyCYnpG8zX8EgDrhR5y3aA+nZnENpGO98Sr
	0L1VcbRFZSNy7yXSsx4hJjZR8TSFg04eX27dhPNPUFppoz1i/Qhpmlh7s8d1pTDVzMKxRS6YwSD
	3ob4t+5zl5PGeu6CtIOPo8pVC/jZsfNgZCVf03FD+1mVI6QEq5ZC7neQSh+hcoebpKuy3fh/42J
	xvvom4tfhhmPJd6G40dNzDtrTUrtlDUQ0lE6kpw==
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id 5b1f17b1804b1-4bdcf85c60dmr186505e9.2.1797885656056;
        Mon, 21 Dec 2026 12:40:56 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm184512185e9.0.2026.12.21.12.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:40:55 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v2 0/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 21:40:38 +0100
Message-ID: <20261221204041.2476024-1-megia.oscar@gmail.com>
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

